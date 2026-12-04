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

import java.util.*;

/** Validate built-in split routes before the config builder resolves their nodes. */
public final class RoutingFallback {
    private static Object call(Object target,String name,Class<?>[] types,Object... args) throws Exception {
        return target.getClass().getMethod(name,types).invoke(target,args);
    }
    private static Object dao(String name) throws Exception {
        Object c=Class.forName("io.nekohasekai.sagernet.database.SagerDatabase").getField("Companion").get(null);
        return call(c,name,new Class<?>[0]);
    }
    public static boolean internal(String name) {
        return "佳嘉 · 主流 AI 聚合分流".equals(name) || "佳嘉 · Telegram 统一分流".equals(name);
    }
    public static List<?> sanitize(List<?> rules) {
        try {
            Object proxies=dao("getProxyDao"), saved=dao("getRulesDao");
            List<Object> result=new ArrayList<>();
            for(Object rule:rules) {
                String name=(String)call(rule,"getName",new Class<?>[0]);
                if(internal(name) && (Boolean)call(rule,"getEnabled",new Class<?>[0])) {
                    long id=(Long)call(rule,"getOutbound",new Class<?>[0]);
                    // Built-in split selectors must refer to a concrete, existing node.
                    if(id<=0 || call(proxies,"getById",new Class<?>[]{long.class},id)==null) {
                        call(rule,"setEnabled",new Class<?>[]{boolean.class},false);
                        call(saved,"updateRule",new Class<?>[]{rule.getClass()},rule);
                        android.util.Log.w("RoutingFallback", name+": selected node missing; disabled split route, ordinary routing applies");
                        continue;
                    }
                }
                result.add(rule);
            }
            return result;
        } catch(Exception e) { throw new IllegalStateException("无法检查单独分流节点",e); }
    }
    /**
     * 老版本首次启动会写入「中国 Play 商店规则」（googleapis.cn 直连），
     * 现在 Google 全系域名固定走代理，这条规则只会把 googleapis.cn 抢成直连，直接删掉。
     * 只删名字和域名都完全对得上那条，不碰用户自己建的规则。
     */
    private static void dropPlayStoreRule() {
        try {
            Object savedDao = dao("getRulesDao");
            List<?> saved = (List<?>) call(savedDao, "allRules", new Class<?>[0]);
            for (Object rule : saved) {
                String name = (String) call(rule, "getName", new Class<?>[0]);
                String domains = (String) call(rule, "getDomains", new Class<?>[0]);
                if (name == null || domains == null) continue;
                boolean playStore = name.contains("Play 商店规则") || name.contains("Play store rule");
                if (!playStore) continue;
                if (!"googleapis.cn".equals(domains.trim())) continue;
                long id = (Long) call(rule, "getId", new Class<?>[0]);
                call(savedDao, "deleteById", new Class<?>[]{long.class}, id);
                android.util.Log.w("RoutingFallback", "dropped legacy play store rule: " + name);
            }
        } catch (Exception error) {
            android.util.Log.w("RoutingFallback", "cannot drop legacy play store rule: " + error);
        }
    }
    public static void sanitizeSaved() {
        dropPlayStoreRule();
        try { sanitize((List<?>)call(dao("getRulesDao"),"allRules",new Class<?>[0])); }
        catch(Exception e) { throw new IllegalStateException("无法检查单独分流节点",e); }
    }
}

