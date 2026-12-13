# open-diving

---

---
AIGC:
    Label: "1"
    ContentProducer: 001191440300708461136T1XGW3
    ProduceID: 86485237ec2b137506b3cf57f77ae49b_ce883684f70d11f1aa13525400ffa3eb
    ReservedCode1: +D7i46bhEFyAdqMRN0yoFmauFa3elM6G6mDJD3d22Vp+CzUCa5pYUFxBVAKEWZHG799QrvKp5AXXnwkW6zZya6U87YdwLz2quIuleLZczYg+lo4LniEdY1BNbQ6IDqnbtWsIHBKCcvBhlzK3SJptRMRh4XD89JUQHd1zZpl46vIiARNZT9/j+KnCI8w=
    ContentPropagator: 001191440300708461136T1XGW3
    PropagateID: 86485237ec2b137506b3cf57f77ae49b_ce883684f70d11f1aa13525400ffa3eb
    ReservedCode2: +D7i46bhEFyAdqMRN0yoFmauFa3elM6G6mDJD3d22Vp+CzUCa5pYUFxBVAKEWZHG799QrvKp5AXXnwkW6zZya6U87YdwLz2quIuleLZczYg+lo4LniEdY1BNbQ6IDqnbtWsIHBKCcvBhlzK3SJptRMRh4XD89JUQHd1zZpl46vIiARNZT9/j+KnCI8w=
---

# 2.5D — 离线镜像包

对 `https://25d.earthtojake.com/` 的完整静态镜像，可脱离原站在本机离线游玩。
原作品版权归 earthtojake 所有，本包仅作本地离线保存与研究用途。

## 内容清单

| 文件 | 说明 | 大小 |
|---|---|---|
| `index.html` | 入口页面（加载画面、canvas 容器） | 2.3 KB |
| `assets/index-bWaQDrg1.js` | 主程序包（Three.js 场景、城市生成、控制逻辑、音频解码） | 5.7 MB |
| `assets/index-B04PzigQ.css` | 样式（加载动画、HUD、字体声明） | 11 KB |
| `assets/crossings-D4z60vKR.mp3` | 背景音乐 1 | 2.1 MB |
| `assets/rooftops-DBAoloaB.mp3` | 背景音乐 2 | 1.9 MB |
| `assets/barlow-*.woff(2)` | 界面字体 Barlow / Barlow Condensed（4 个文件） | 81 KB |
| `robots.txt` | 原站 robots 与内容信号声明 | — |

站点为程序化生成场景：几何、材质、贴图、着色器全部内嵌在 JS 包中，**不额外加载模型、纹理或 WASM**，因此上述文件即完整资源集。

## 运行方式

页面使用 ES Module 与 `fetch`，浏览器在 `file://` 协议下会拦截，因此**必须通过本地 HTTP 服务打开**，不能直接双击 `index.html`。

### 方式一：一键脚本

- Windows：双击 `start.bat`
- macOS / Linux：`bash start.sh`

脚本会自动启动本地服务并打开浏览器。

### 方式二：手动

```bash
cd 25d-offline
python3 -m http.server 8080
```

然后浏览器访问 <http://localhost:8080/>。

## 操作说明

| 按键 | 功能 |
|---|---|
| W / A / S / D | 移动 |
| Shift（按住） | 冲刺 |
| Space | 跳跃 |
| E（按住） | 摆荡 |
| Esc | 显示全部控制说明 |

## 离线化处理说明

- 资源引用均为相对路径（`./assets/...`），音频通过 `import.meta.url` 相对主包解析，无需改写代码即可本地运行。
- 主包中仅存在两处外部网络行为：一处为 `fetch("/play")` 访问统计，触发条件被硬编码判定为 `location.origin === "https://25d.earthtojake.com"`，本地运行时不满足条件，不会发起任何外网请求；另一处为 `w3.org` 的 XML 命名空间常量，不产生请求。
- 已确认不存在 Service Worker、WebSocket、CDN 依赖、远程字体或第三方接口。
- 页面无 `sourcemap`（原站 `.js.map` 返回 404），故本包为发布态代码，未做反混淆改写。

## 校验

```bash
md5sum assets/index-bWaQDrg1.js   # 96f583bec2cd27e718bd82c84066744e
```
*（内容由AI生成，仅供参考）*
