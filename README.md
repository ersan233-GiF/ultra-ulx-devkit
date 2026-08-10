# Ultra ULX DevKit — 开发配套工具与配置

> 私有仓库 · 配合 [Ultra-ULX](https://github.com/ersan233-GiF/Ultra-ULX) 开发使用

Ultra ULX 的**开发/发布配套**：代码风格、语言服务器配置、VS Code 工作区、发布去注释工具。

## 文件说明

| 文件 | 用途 |
|------|------|
| `.luarc.json` | GLuaLS 语言服务器诊断配置（GMod 全局函数白名单，消除误报） |
| `.gluarc.json` | 备用 GLua 全局配置 |
| `.editorconfig` | 统一代码风格（UTF-8 / Tab / CRLF） |
| `.vscode/settings.json` | VS Code 工作区设置（文件嵌套、大纲、Git 时间线、GLua 缩进、搜索排除） |
| `.vscode/extensions.json` | 推荐扩展（gmod-glua-ls / GitLens / sumneko.lua） |
| `strip_comments.py` | 发布用 Lua 注释剥离器（**推荐**，健壮：支持块注释/长字符串，PowerShell 中文路径无碍） |
| `strip_comments.ps1` | 发布用注释剥离器（旧版 PowerShell 脚本，注意中文路径需 UTF-8 with BOM） |

## 开发流程

```bash
# 1. 开发：在 Ultra-ULX 仓库（addons/Ultra ULX）改代码
#    用 VS Code 打开，安装推荐扩展，.luarc.json 提供语法检查

# 2. 生成发布包（去注释）
#    E:\steam\steamapps\common\GarrysMod\发布包\
python strip_comments.py "E:\steam\steamapps\common\GarrysMod\发布包\Ultra ULX\lua"

# 3. 打包
tar -a -c -f Ultra_ULX_vX.Y.Z.zip -C 发布目录 "Ultra ULX"

# 4. 推送 GitHub + 创建 Release + 上传 zip 附件
```

## 版本管理约定
- 版本号位于 `lua/ulx/shared/defines.lua` 的 `ulx.VERSION` / `ulx.VERSION_STR`
- 更新日志写入根 `README.md` 的"更新日志"章节
- 发布包 = 开发版去注释；GitHub 仓库 `Ultra ULX/` 子目录 = 发布包 + `.gitignore` + `addon.txt`

## 关联仓库
- [Ultra-ULX](https://github.com/ersan233-GiF/Ultra-ULX) — 插件本体（公开）
