# 对上游的修改说明

JiajiaBox 基于 NekoBox for Android / SagerNet，并包含修改过的 sing-box、libcore
与 libneko。本文件汇总修改范围；逐条变更、日期与作者以 Git 提交历史为准。

上游项目与许可证：

- NekoBox for Android：GPL-3.0-or-later
- SagerNet / libcore：GPL-3.0-or-later
- sing-box：GPL-3.0-or-later（含名称使用/非关联条款）
- libneko：GPL-3.0-or-later
- 其他随附组件：见 `assets/licenses/UPSTREAM-NOTICES.txt`

## JiajiaBox 修改部分

### 客户端与界面

- 品牌、图标与启动页
- 首页卡片、抽屉导航、玻璃/模糊效果与动画
- 主题配色、节点列表与延迟状态显示
- 订阅导入、流量显示、更新检查与关于页
- 订阅拉取统一 User-Agent `JiajiaBox/Android/0.0.5`
- 订阅私有 DoH 通过标准 sing-box JSON 的 `dns.servers` / `dns.rules` 下发，
  使用现有 `SubscriptionDns` 管线（见 [SUBSCRIPTION-SINGBOX.md](SUBSCRIPTION-SINGBOX.md)）
- 启动更新检查改为打开应用时直连检查，并支持“跳过此版本”
- Clash API / Yacd 入口与连接详情界面

### 分流与路由

- AI 分流与 Telegram 分流规则
- Google 全系域名固定走代理：声明 `geosite:google` 规则集并前置于 CN 分流之前，
  直连规则中的 Google 域名一律剔除；不再创建「Play 商店规则（`googleapis.cn` 直连）」，
  已有安装会自动清除该规则
- CN 域名/IP 分流与 `gvt1-cn.com` / `gvt1.com` 强制代理规则
- 路由优先级、规则排序与运行时规则应用
- 节点列表排序：订阅顺序按 `userOrder`，延迟排序按「已测延迟升序 + 未测置后」，
  延迟刷新后自动重排
- 移除分应用代理（Apps VPN mode）：设置项隐藏，VPN 恒为全设备模式
- 地球/地区统计与连接出口展示

### 协议与原生核心

- sing-box 核心的 JiajiaBox 修改（JNI/libbox 绑定、应用流量、诊断、Clash API
  配置等）
- Nowhere NW3 客户端出站与相关导入/测试工具
- Trojan-Go、Mieru 等协议接入
- VLESS Encryption（`mlkem768x25519plus`）客户端支持，兼容 Reality + Vision
- 原生库构建脚本与 Android NDK 交叉编译配置
- MX 协议伴生核心接入（可选）：`MundoCore` / `MundoProbe` / `MundoEnsure`，运行时
  `dlopen` 官方 `libmundoproxy.so`，经 `libtun2socks.so` 启动本地 SOCKS；sing-box
  仅改写 MX 节点出站；应用自身排除出 VPN 以避免回环。该接入代码按 GPL-3.0 发布，
  两个闭源 `.so` 不属于 GPL-3.0，详见 [MUNDO-INTEGRATION.md](MUNDO-INTEGRATION.md)。

### 发布与工具

- 版本号、内部版本号显示与 Release 流程
- 差分 APK 打包、源码同步、校验与发布脚本
- 许可证、第三方声明与构建文档整理

## 许可证

JiajiaBox 原创代码与上述修改部分按 GPL-3.0 发布。上游组件仍适用其原许可证，
相关版权声明保留在 `assets/licenses/`。本软件不是任何上游项目的官方发行版，
也不表示上游认可或背书。

对应源码与构建方式：

- https://github.com/weilai090624-code/JiajiaBox
- [BUILDING.md](BUILDING.md)
- [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md)
