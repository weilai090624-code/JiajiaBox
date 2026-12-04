/*
 * Copyright (c) 2026 weilai090624-code
 *
 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, either version 3 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program.  If not, see <https://www.gnu.org/licenses/>.
 */

package io.nekohasekai.sagernet.ui;

import org.json.JSONArray;
import org.json.JSONObject;

/**
 * Google 全系域名默认走代理。
 *
 * 自带配置里 Google 域名清单只覆盖 google.com 一系（由 RequestedUpdates 生成），
 * googleapis.cn / google.cn / gstatic.cn 这些国内域名会被 geosite:cn、cn-ip
 * 以及首次启动写入的「Play 商店规则」抢走，结果是 Google 商店、登录、部分接口走直连。
 * 这里在运行配置上兜底：
 *   1. 从所有直连（direct / bypass）规则里剥掉 Google 域名，空规则直接丢弃；
 *   2. 在 DNS 劫持规则之后插入一条 Google → proxy 的域名规则；
 *   3. 顺带把 Google 域名固定到 fake-ip，避免被 geosite:cn 解析成国内地址。
 */
public final class GoogleForceProxy {

    private static final String RULE_SET_TAG = "geosite:google";

    private static final String[] SUFFIXES = {
        "google.com", "google.cn", "google.com.hk", "google.co.jp", "google.com.tw",
        "googleapis.com", "googleapis.cn",
        "gstatic.com", "gstatic.cn",
        "googleusercontent.com", "googlevideo.com", "googlezip.net",
        "googleadservices.com", "googlesyndication.com", "googletagservices.com",
        "google-analytics.com", "googletagmanager.com", "app-measurement.com",
        "googlecommerce.com", "googlehosted.com", "googlesource.com",
        "google.dev", "google.org", "g.co", "goo.gl",
        "gmail.com", "googlemail.com",
        "ggpht.com", "gvt1.com", "gvt2.com", "gvt3.com",
        "youtube.com", "youtu.be", "youtube-nocookie.com", "ytimg.com",
        "doubleclick.net", "android.com", "withgoogle.com", "recaptcha.net",
        "gmodules.com", "firebaseio.com", "firebaseapp.com", "crashlytics.com",
        "1e100.net", "googleblog.com", "thinkwithgoogle.com"
    };

    /** 匹配器字段：规则剥空之后靠它们判断是否还能留下。 */
    private static final String[] MATCHERS = {
        "domain", "domain_suffix", "domain_keyword", "domain_regex",
        "ip_cidr", "rule_set", "package_name", "process_name",
        "port", "port_range", "protocol", "network",
        "source_ip_cidr", "geoip", "geosite", "query_type"
    };

    private static boolean isGoogle(String value) {
        if (value == null) return false;
        String name = value.trim().toLowerCase();
        if (name.isEmpty()) return false;
        for (String suffix : SUFFIXES) {
            if (name.equals(suffix) || name.endsWith("." + suffix)) return true;
        }
        return false;
    }

    private static boolean isDirect(JSONObject rule) {
        String outbound = rule.optString("outbound");
        return "direct".equals(outbound) || "bypass".equals(outbound);
    }

    /** sing-box 一般写数组，但兼容换行分隔的字符串写法。 */
    private static JSONArray asArray(JSONObject rule, String key) {
        JSONArray list = rule.optJSONArray(key);
        if (list != null) return list;
        String raw = rule.optString(key, "");
        if (raw.isEmpty()) return null;
        JSONArray built = new JSONArray();
        for (String part : raw.split("\n")) {
            String value = part.trim();
            if (!value.isEmpty()) built.put(value);
        }
        return built;
    }

    /** 从 domain / domain_suffix 里去掉 Google 域名；返回是否改过。 */
    private static boolean stripGoogle(JSONObject rule) {
        boolean changed = false;
        for (String key : new String[]{"domain", "domain_suffix"}) {
            JSONArray list = asArray(rule, key);
            if (list == null) continue;
            JSONArray kept = new JSONArray();
            for (int index = 0; index < list.length(); index++) {
                String value = list.optString(index);
                if (isGoogle(value)) {
                    changed = true;
                } else {
                    kept.put(value);
                }
            }
            if (changed) {
                try {
                    if (kept.length() == 0) rule.remove(key);
                    else rule.put(key, kept);
                } catch (Exception ignored) {
                }
            }
        }
        return changed;
    }

    /** rule_set 规则：route 里用 outbound，dns 里用 server。 */
    private static JSONObject setRule(String field) throws Exception {
        JSONObject rule = new JSONObject();
        JSONArray tags = new JSONArray();
        tags.put(RULE_SET_TAG);
        rule.put("rule_set", tags);
        if ("server".equals(field)) {
            rule.put("server", "dns-fake");
        } else {
            rule.put("outbound", "proxy");
            rule.put("action", "route");
        }
        return rule;
    }

    private static boolean hasMatcher(JSONObject rule) {
        for (String key : MATCHERS) {
            if (rule.has(key)) return true;
        }
        return false;
    }

    public static String apply(String config) {
        try {
            JSONObject root = new JSONObject(config);
            JSONObject route = root.optJSONObject("route");
            if (route == null) return config;
            JSONArray rules = route.optJSONArray("rules");
            if (rules == null) return config;
            // 没有名为 proxy 的出站（自定义配置）就原样返回，别把流量指到不存在的 tag
            JSONArray outbounds = root.optJSONArray("outbounds");
            boolean hasProxy = false;
            if (outbounds != null) {
                for (int index = 0; index < outbounds.length(); index++) {
                    JSONObject outbound = outbounds.optJSONObject(index);
                    if (outbound != null && "proxy".equals(outbound.optString("tag"))) hasProxy = true;
                }
            }
            if (!hasProxy) {
                record("Google force-proxy skipped: no proxy outbound");
                return config;
            }

            // geosite.db 里的 google 分类（922 条精确域名 + 839 条后缀 + 2 条正则），
            // 比手写后缀表全，也自动带上 google.cn / googleapis.cn 这些国内域名。
            boolean useSet = false;
            JSONArray ruleSets = route.optJSONArray("rule_set");
            if (ruleSets == null) ruleSets = new JSONArray();
            for (int index = 0; index < ruleSets.length(); index++) {
                JSONObject entry = ruleSets.optJSONObject(index);
                if (entry != null && RULE_SET_TAG.equals(entry.optString("tag"))) useSet = true;
            }
            if (!useSet) {
                JSONObject entry = new JSONObject();
                entry.put("type", "local");
                entry.put("format", "binary");
                entry.put("path", RULE_SET_TAG);
                entry.put("tag", RULE_SET_TAG);
                ruleSets.put(entry);
                route.put("rule_set", ruleSets);
                useSet = true;
            }

            JSONArray cleaned = new JSONArray();
            for (int index = 0; index < rules.length(); index++) {
                JSONObject rule = rules.optJSONObject(index);
                if (rule == null) {
                    cleaned.put(rules.get(index));
                    continue;
                }
                if (isDirect(rule) && stripGoogle(rule) && !hasMatcher(rule)) continue;
                cleaned.put(rule);
            }

            // 与 X 的做法一致：插在 DNS 劫持/端口 53 规则之后，前面只留嗅探类动作
            int insertAt = 0;
            for (int index = 0; index < cleaned.length(); index++) {
                JSONObject candidate = cleaned.optJSONObject(index);
                if (candidate == null) continue;
                if ("hijack-dns".equals(candidate.optString("action"))) {
                    insertAt = index + 1;
                    break;
                }
                JSONArray ports = candidate.optJSONArray("port");
                if (ports != null) {
                    boolean dns = false;
                    for (int port = 0; port < ports.length(); port++) {
                        if (ports.optInt(port) == 53) dns = true;
                    }
                    if (dns) {
                        insertAt = index + 1;
                        break;
                    }
                }
            }

            JSONObject forced = new JSONObject();
            JSONArray domains = new JSONArray();
            for (String suffix : SUFFIXES) domains.put(suffix);
            forced.put("domain_suffix", domains);
            forced.put("outbound", "proxy");
            forced.put("action", "route");

            JSONArray next = new JSONArray();
            for (int index = 0; index < insertAt; index++) next.put(cleaned.get(index));
            if (useSet) next.put(setRule("outbound"));
            next.put(forced);
            for (int index = insertAt; index < cleaned.length(); index++) next.put(cleaned.get(index));
            route.put("rules", next);

            // DNS：Google 域名交给 fake-ip，避免 geosite:cn 把它们解析成国内地址
            JSONObject dns = root.optJSONObject("dns");
            if (dns != null) {
                JSONArray servers = dns.optJSONArray("servers");
                boolean fake = false;
                if (servers != null) {
                    for (int index = 0; index < servers.length(); index++) {
                        JSONObject server = servers.optJSONObject(index);
                        if (server != null && "dns-fake".equals(server.optString("tag"))) fake = true;
                    }
                }
                JSONArray dnsRules = dns.optJSONArray("rules");
                if (fake && dnsRules != null) {
                    JSONObject fakeRule = new JSONObject();
                    JSONArray dnsDomains = new JSONArray();
                    for (String suffix : SUFFIXES) dnsDomains.put(suffix);
                    fakeRule.put("domain_suffix", dnsDomains);
                    fakeRule.put("server", "dns-fake");
                    JSONArray merged = new JSONArray();
                    if (useSet) merged.put(setRule("server"));
                    merged.put(fakeRule);
                    for (int index = 0; index < dnsRules.length(); index++) merged.put(dnsRules.get(index));
                    dns.put("rules", merged);
                }
            }

            return root.toString();
        } catch (Exception error) {
            record("Google force-proxy skipped: " + error);
            return config;
        }
    }

    private static void record(String message) {
        try {
            android.util.Log.w("GoogleRoute", message);
            android.content.Context context = (android.content.Context) Class.forName("io.nekohasekai.sagernet.ktx.UtilsKt")
                .getMethod("getApp").invoke(null);
            java.io.File directory = context.getCacheDir();
            if (!new java.io.File(directory, "diagnostic-recording").exists()) return;
            try (java.io.FileOutputStream stream =
                     new java.io.FileOutputStream(new java.io.File(directory, "diagnostic.log"), true)) {
                stream.write((System.currentTimeMillis() + " [GoogleRoute] " + message + "\n").getBytes("UTF-8"));
            }
        } catch (Throwable ignored) {
        }
    }
}
