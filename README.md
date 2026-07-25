# wind_zh

nanamo 系列脚本使用的 **WindUI 汉化 fork**。

- 基于上游 [WindUI](https://github.com/Footagesus/WindUI)(MIT),不做大功能改动。
- 面向用户的英文文案已汉化(搜索框、关闭弹窗、输入占位、取色器、密钥系统等)。
- Section 默认始终展开(不折叠);手机端最小化悬浮按钮改为柔边正方形 + 居中 logo,可拖动。

## 加载

```lua
local WindUI = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/SANYE-CH/wind_zh/main/dist/main.lua"
))()
```

## 构建

```powershell
# 需 darklua(同上游 aftman.toml:seaofvoices/darklua@0.17.1)
darklua process src/Init.lua dist/main.lua --config build/darklua.nanamo.config.json
```

`build/darklua.nanamo.config.json`:bundle + `remove_types` + 常规压缩,**不**使用 `dense` 生成器,
以保留中文原始 UTF-8、避免 `\u{}` 转义,兼容各执行器 `loadstring`。

## 目录

- `src/` — fork 源码(已汉化)
- `build/` — darklua 构建配置
- `dist/main.lua` — 打包产物(对外 raw 分发)
- `main.client.lua` — 上游完整示例(查阅 API 用)

## 许可

继承上游 WindUI 的 MIT 许可(见 `LICENSE`)。