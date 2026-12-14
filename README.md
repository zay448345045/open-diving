# 2.5D 离线镜像（25d.earthtojake.com）

把原站完整扒下来并可本地离线游玩的静态镜像，同时部署在 GitHub Pages 上，大文件走 jsDelivr 加速。

## 目录结构

```
index.html                     入口（含 CDN 加速引导脚本，位于 body 末尾）
assets/index-bWaQDrg2.js       主包（Three.js 场景、解密后逻辑改写版）
assets/index-B04PzigQ.css      样式
assets/rooftops-DBAoloaB.mp3   音乐
assets/crossings-D4z60vKR.mp3  音乐
assets/barlow-*.woff(2)        Barlow 字体 4 个
scene/scene.bin                场景数据（源站 ECDH 加密资源的解密明文）
start.sh / start.bat           本地一键启动脚本
```

## 本地运行

ES Module 与 fetch 在 `file://` 下会被浏览器拦截，必须通过本地 HTTP 服务打开：

- macOS / Linux：`./start.sh`
- Windows：双击 `start.bat`
- 手动：在解压目录执行 `python3 -m http.server 8000`，浏览器打开 http://127.0.0.1:8000

## 源站协议说明

原站场景资源不是普通静态文件：
- bundle 内资源清单为 `./scene/36a0d105594b6746-0`（无扩展名，直接 GET 返回 404）；
- 真实协议为客户端生成 P-256 ECDH 密钥对，POST 65 字节未压缩公钥，服务端返回 65 字节公钥 + 12 字节 IV + AES-256-GCM 密文，AAD 为 URL pathname；
- 本镜像已用 Node.js 复现协议取回明文，保存为 `scene/scene.bin`（3,204,029 B），并改写主包的加载函数为普通静态 fetch。

## CDN 加速（GitHub Pages 部署时）

GitHub Pages 在中国大陆单连接吞吐仅约 5 KB/s，主包 5.7 MB 需要一分多钟，表现为"进度条不动"。
`index.html` 中的引导脚本按域名判断：

- `*.github.io` → 主包、样式、场景从 `https://cdn.jsdelivr.net/gh/zay448345045/open-diving@v3/` 加载（实测约 2.3 MB/s）；
- 其它环境（本地 HTTP 服务）→ 全部走相对路径，完全离线。

场景地址在主包内用 `new URL("../scene/scene.bin", import.meta.url)` 解析，因此无论主包来自 jsDelivr 还是本地目录都能命中同级 `scene/` 目录。

### 版本 tag 与更新流程

jsDelivr 对分支名（`@main`）有约 12 小时缓存，因此使用固定 tag `@v3`。改动任何文件后：

1. 提交文件到 `main`；
2. 新建 tag（如 `v4`）指向该 commit；
3. 把 `index.html` 里 `open-diving@v3/` 改成 `open-diving@v4/`，提交；
4. 必要时刷新缓存：`https://purge.jsdelivr.net/gh/zay448345045/open-diving@v4/<path>`。

### 关于 gh-proxy 类加速站

gh-proxy / ghfast 等服务只适合下载单个文件（`https://ghfast.top/https://raw.githubusercontent.com/...`），实测返回 `content-type: text/plain`，`<script type="module" src>` 会因 MIME 不是 JavaScript 被浏览器拒绝执行，不能直接作为站点资源引用。

## 校验值

| 文件 | 大小 (B) | MD5 |
|---|---|---|
| index.html | 3162 | 2f3d90de39f7edcb14654a358194996d |
| assets/index-bWaQDrg2.js | 5736186 | 1e528d78b83e210bac91198378c72313 |
| scene/scene.bin | 3204029 | 76aa9c8d725c9dd12aa5b3d3d6c904bd |
| assets/index-B04PzigQ.css | 11070 | 0f25eacf20e7ba270af3c154137a7eae |

## 操作说明

WASD 移动，Shift 疾跑，Space 跳跃，按住 E 摆荡，Esc 查看全部控制。

## 合法性与来源

仅作个人离线研究用途，原始内容版权归 earthtojake 所有。
