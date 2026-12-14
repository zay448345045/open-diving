# 2.5D 离线镜像（25d.earthtojake.com）

把原站完整扒下来并可本地离线游玩的静态镜像，同时部署在 GitHub Pages 上，并接入 GitHub 文件加速站实现整站加速。

## 目录结构

```
index.html                     入口（含加速引导脚本，位于 body 末尾）
assets/index-bWaQDrg2.js       主包（Three.js 场景、源站 ECDH 协议解密后改写）
assets/index-B04PzigQ.css      样式
assets/rooftops-DBAoloaB.mp3   音乐
assets/crossings-D4z60vKR.mp3  音乐
assets/barlow-*.woff(2)        Barlow 字体 4 个
scene/scene.bin                场景数据（源站加密资源的解密明文）
start.sh / start.bat           本地一键启动脚本
```

## 本地运行

ES Module 与 fetch 在 `file://` 下会被浏览器拦截，必须通过本地 HTTP 服务：

- macOS / Linux：`./start.sh`
- Windows：双击 `start.bat`
- 手动：在解压目录执行 `python3 -m http.server 8000`，打开 http://127.0.0.1:8000

本地模式下引导脚本直接按相对路径加载，不访问任何外部网络，完全离线。

## 源站协议说明

原站场景资源不是普通静态文件：
- bundle 内资源清单为 `./scene/36a0d105594b6746-0`（无扩展名，直接 GET 返回 404）；
- 真实协议为客户端生成 P-256 ECDH 密钥对，POST 65 字节未压缩公钥，服务端返回 65 字节公钥 + 12 字节 IV + AES-256-GCM 密文，AAD 为 URL pathname；
- 本镜像已用 Node.js 复现协议取回明文，保存为 `scene/scene.bin`（3,204,029 B），并把主包加载函数改写为普通静态 fetch。

## 加速方案（GitHub Pages 部署时）

GitHub Pages 在中国大陆单连接吞吐仅约 5 KB/s，直接加载 5.7 MB 主包需要一分多钟，表现为"进度条不动"。

`index.html` 中的引导脚本按域名判断，`*.github.io` 时启用加速链：

| 顺序 | 加速源 | 说明 |
|---|---|---|
| 1 | `https://gh.jsdelivr.fyi/https://raw.githubusercontent.com/...` | 主用 |
| 2 | `https://github.fxxk.dedyn.io/https://raw.githubusercontent.com/...` | 备用 |
| 3 | `https://cdn.jsdelivr.net/gh/zay448345045/open-diving@v4/` | 兜底 |
| 4 | 同源 Pages 相对路径 | 最终回落 |

### 为什么不能直接写 `<script src>`

实测这类 gh-proxy 加速站对 raw 文件统一返回 `content-type: text/plain`，浏览器会按 MIME 策略拒绝执行模块脚本。因此引导脚本改用：

1. `fetch(加速源 URL)` 取回文本；
2. `new Blob([code], {type:'text/javascript'})` + `URL.createObjectURL`；
3. `import(blobURL)` 执行。

CSS 同理：取回文本后把 `url(./xxx.woff2)` 改写为加速源绝对地址，再以 `<style>` 内联，规避 `text/plain` 不能作为样式表的问题。字体、mp3、场景文件因为都是二进制 fetch 或字体加载，不受 MIME 限制，直接走加速源。

### 资源基址注入

主包通过 `window.__ASSET_ROOT__` 获取资源根地址（引导脚本在 import 前写入），场景在 `__ASSET_ROOT__ + "scene/scene.bin"`，音频在 `__ASSET_ROOT__ + "assets/"`。未注入时（本地、同源回退）退回 `new URL("../", import.meta.url)` 相对解析。

### 更新流程

1. 修改文件并提交到 `main`；
2. 新建 tag 指向该 commit（如 `v5`）；
3. 把 `index.html` 里的 `VER = 'v4'` 改成 `'v5'`，提交；
4. 如需刷新 jsDelivr 缓存：`https://purge.jsdelivr.net/gh/zay448345045/open-diving@v5/<path>`。

## 实测数据

| 资源 | Pages 直连 | 全加速（gh.jsdelivr.fyi） |
|---|---|---|
| 主脚本 5.7 MB | 64.8 s | 0.38 s（传输 2.35 MB） |
| 场景 3.2 MB | 79.6 s | 2.34 s |
| CSS | 0.68 s | 0.24 s |
| 字体 woff2 × 2 | 未测 | 0.41 / 0.40 s |
| 进度条到 100% | >260 s | 30.8 s |

进度条剩余时间主要来自无 GPU 环境的软件渲染与着色器编译，非网络瓶颈。

## 校验值

| 文件 | 大小 (B) | MD5 |
|---|---|---|
| index.html | 5242 | 见仓库最新提交 |
| assets/index-bWaQDrg2.js | 5736247 | 见仓库最新提交 |
| scene/scene.bin | 3204029 | 76aa9c8d725c9dd12aa5b3d3d6c904bd |
| assets/index-B04PzigQ.css | 11070 | 0f25eacf20e7ba270af3c154137a7eae |

## 操作说明

WASD 移动，Shift 疾跑，Space 跳跃，按住 E 摆荡，Esc 查看全部控制。

## 合法性与来源

仅作个人离线研究用途，原始内容版权归 earthtojake 所有。
