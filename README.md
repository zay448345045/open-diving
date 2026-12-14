# 2.5D 离线镜像

来源：https://25d.earthtojake.com/
本目录是可直接离线运行的静态镜像（无任何外网依赖）。

## 运行方式

浏览器的 ES Module 与 fetch 在 file:// 下会被拦截，必须通过本地 HTTP 服务打开：

- macOS / Linux：`./start.sh`（默认 8080 端口）
- Windows：双击 `start.bat`
- 或手动：`python3 -m http.server 8080`，然后访问 http://localhost:8080/

## 与原站的差异

原站的场景数据（几何、贴图）不是静态文件，而是服务端按 ECDH + AES-256-GCM 动态加密后返回（客户端 POST 65 字节 P-256 公钥，服务端返回公钥 + IV + 密文）。静态托管无法执行该协议，因此离线版做了两处等效改造：

1. 原加密场景资源已按协议取回并解密为明文，存放于 `scene/scene.bin`（3,204,029 字节，内容为 json + webp 贴图 + glTF 二进制）。
2. `assets/index-bWaQDrg2.js` 中场景加载函数改为对该明文文件做 GET 请求，其余渲染逻辑保持不变（`scene.bin` 长度与原始 length 校验值一致）。

原站访问统计（`/play` POST）仅在 origin 为原站域名时触发，本地不会发出任何请求。

## 操作说明

WASD 移动，按住 Shift 疾跑，Space 跳跃，按住 E 荡绳，Esc 查看全部控制。

## 文件校验（md5）

```
2d9d59844f6f271bb907d088cf13aa0b  index.html
c8da8f11dcb15a8bf976dce8ba4918ce  assets/index-bWaQDrg2.js
0f25eacf20e7ba270af3c154137a7eae  assets/index-B04PzigQ.css
76aa9c8d725c9dd12aa5b3d3d6c904bd  scene/scene.bin
5030e4aa04c7ea5ffd8d0bc1b11a0412  assets/rooftops-DBAoloaB.mp3
08e5cdc1e25bd468ae4cc92dc8c38006  assets/crossings-D4z60vKR.mp3
```
