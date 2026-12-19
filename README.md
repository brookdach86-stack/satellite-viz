![Original Work](https://img.shields.io/badge/Original-Wei%20Luo-brightgreen)
![GPG Signed](https://img.shields.io/badge/GPG-Signed-brightgreen)
![Stack](https://img.shields.io/badge/Stack-Cesium%20%7C%20satellite.js-9cf)
![License Apache 2.0](https://img.shields.io/badge/License-Apache%202.0-blue)

---

<!--
@Author: Wei Luo (brookdach86-stack@users.noreply.github.com)
@GitHub: https://github.com/brookdach86-stack
@Note: All original work, for citation please include source. Learning path: CSAPP Lab -> CUDA Kernel -> Triton -> LLM Inference
-->


# Satellite Constellation Visualization

![main view](./figures/fig0_main_view.png)

基于 Cesium + satellite.js 的真实轨道可视化：5 颗在轨卫星（实时 TLE）对 5 个地面站的过顶窗口计算与可见性分段渲染。

上图：2026-11-27 06:47 UTC，北京站对 ISS 可见（仰角 4.2°，斜距 1929 km，属 06:38–06:48 那次过顶的末段）。金色粗段为可见弧段，绿色虚线为地面站→卫星视线，左下为当日全部过顶窗口（UTC）。

## 功能

- **真实 TLE 轨道**：从 CelesTrak 拉取最新根数，网络失败回退离线缓存；SGP4 传播 + ECI→ECF 转换
- **可见窗口计算**：地面站 → 卫星仰角 ≥ 0° 的过顶弧段，轨道按可见性分段着色
- **动态视线**：地面站 → 关注卫星的实时视线，仅可见时显示
- **地面站切换**：北京 / 上海 / 广州 / 喀什 / 青岛

## 卫星与地面站

| 卫星 | NORAD | 轨道倾角 |
| ---- | ----- | -------- |
| ISS | 25544 | 51.6° |
| 天宫 | 48274 | 41.5° |
| Landsat 9 | 49260 | 98.2° |
| Sentinel-2A | 40697 | 98.6° |
| 哈勃 | 20580 | 28.5° |

地面站：北京、上海、广州、喀什、青岛。

## 技术栈

- [Cesium](https://cesium.com/) 1.147 — 3D 地球渲染
- [satellite.js](https://github.com/shashwatak/satellite-js) 4.1 — SGP4 轨道传播
- Node.js `http` 零依赖静态服务

## 运行

```bash
start.bat        # 一键启动
node server.js   # 手动启动
```

浏览器打开 <http://localhost:8080>。

> localhost:8080 是本地服务，必须先跑上面任一命令；服务没起时点链接是空白页。

> 右上角状态面板的帧率读数默认隐藏，调试时在 URL 加 ?fps=1（<http://localhost:8080/?fps=1>）即可显示。

渲染：底图为 ArcGIS World Imagery（需联网，断网自动回退内置 NaturalEarthII），HiDPI 全分辨率渲染 + 2× MSAA。
