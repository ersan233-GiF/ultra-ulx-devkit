# Ultra ULX DevKit — 开发配套心得

> 私有 · 配合 Ultra-ULX 开发的工具与配置

## 为什么有这个仓库
Ultra ULX 的**开发配置与发布工具**不属于插件本体（不能进发布包），单独收纳便于换机后快速恢复开发环境。

## 关键经验
1. **去注释工具选 Python 而非 PowerShell**：`strip_comments.ps1` 含中文路径（发布包），PowerShell 5.1 默认按 GBK 解析脚本会读错路径（报 PathNotFound 且处理 0 文件）。`strip_comments.py` 用 UTF-8 + 完整状态机（行注释/块注释/普通字符串/长字符串），更健壮。
2. **GLuaLS 全局白名单**：`.luarc.json` 把 GMod 全局（SERVER/CLIENT/player/ents/hook...）全列进 `diagnostics.globals`，否则 VS Code 满屏"undefined global"误报。新用到的全局要先加进白名单。
3. **.editorconfig 统一风格**：UTF-8 / Tab / CRLF，所有协作者（或新机）打开即一致。
4. **VS Code 工作区**：`settings.json` 里开启文件嵌套、GLua 缩进、搜索排除（cache/download/dupes/saves），大目录搜索不卡。

## 换机恢复步骤
```bash
# 新电脑
git clone https://github.com/ersan233-GiF/ultra-ulx-devkit.git
# 把 .luarc.json / .editorconfig / .vscode/ 复制到 Ultra-ULX 项目根
# 安装 .vscode/extensions.json 里推荐的扩展
```

## 文件与用途
| 文件 | 用途 |
|------|------|
| `strip_comments.py` / `.ps1` | 发布去注释 |
| `.luarc.json` / `.gluarc.json` | GLuaLS 全局白名单 |
| `.vscode/` | 工作区配置 + 推荐扩展 |
| `.editorconfig` | 代码风格 |

## 关联仓库
- `Ultra-ULX` — 插件本体（公开）
