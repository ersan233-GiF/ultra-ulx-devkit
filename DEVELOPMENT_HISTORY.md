# GMod 开发历程与项目总览

> 整理日期：2026-08-10 · 本次会话（Copilot 协作）完整开发记录

## 一、项目生态总览

| 分组 | 仓库 | 可见性 | 定位 |
|------|------|--------|------|
| GMod 插件 | `gmod-lidar-core` | 私有 | LIDAR 点云采集引擎 |
| | `gmod-lidar-server` | 私有 | LIDAR 显示端（中继+3D查看器）|
| | `gmod-data-crawler` | 私有 | 运动/物理数据采集 |
| | `gmod-game-bridge` | 私有 | GMod↔Python HTTP 桥接 |
| | `gmod-ai-hud` | 私有 | 客户端 AI HUD |
| | `gmod-scanner` | 私有 | 场景扫描 |
| | `gmod-test-autorun` | 私有 | autorun 加载测试 |
| AI 工具 | `vision-proxy` | 私有 | 纯文本 LLM 识图代理 |
| | `gmod-yolo-model` | 私有 | YOLOv8n 模型备份 |
| Ultra ULX | `Ultra-ULX` | 公开 | 插件本体（发布版）|
| | `ultra-ulx-source` | 私有 | **开发版源码**（带注释，继续开发用）|
| | `ultra-ulx-devkit` | 私有 | 开发配套+迁移指南（本仓库）|
| 其他（原有）| `jinghui` / `gmod-modplay` / `ulx-html` | — | 未改动 |

## 二、本次开发时间线（2026-08-10）

1. **分析目录**：梳理 addons 全部插件（第三方 vs 自研）
2. **上传 6 个自研插件**：全部私有仓库，含开发文件
3. **对比 Ultra-ULX**：发现 GitHub 代码与本地一致，但 README 落后、残留 6 个废弃文件、无 Release → 更新 + 清理
4. **代码审查 + 修复 Ultra-ULX**：v2.72.0（1 P0 + 5 P1 + 若干 P2），重建发布包，发布 Release
5. **检索配套工具**：发现 `lidar_server` / `vision-proxy` / `yolov8n.pt` → 上传 3 个新私有仓库
6. **建 devkit**：收纳 GLuaLS 配置、VS Code 工作区、发布去注释工具
7. **全仓库文档化**：每个仓库补 `ARCHITECTURE.md` + `DEVELOPMENT.md`（架构 + 心得）
8. **迁移准备**：备份开发版（`ultra-ulx-source`）+ 运行时配置 zip + `MIGRATION.md`

## 三、关键决策与踩坑（精华）

### 架构级
- **hook 系统双重执行（P0）**：自定义 `hook.Call` 在回退原生后又导入历史钩子 → 所有旧钩子执行两次。修复：**不导入历史钩子**，由原生系统执行。
- **ULX 共存机制**：独立数据目录 `data/ultra_ulx/` + `InitPostEntity` 重注册覆盖 → 删除即恢复原版。
- **硬编码模块清单**：避免 `file.Find` 跨 addon 误加载。

### 命令系统
- **opposite 参数坑**：`setOpposite` 的 `oppositeArgs` 索引**从 1 开始含 CallingPlayerArg**，且**只传 truthy 值**（false/0 不会生效）→ `!unwhip`、`!endmaintenance` 曾失效。
- **语义统一**：`mute=禁文字`、`gag=禁语音` 全项目一致（tmute/tgag 与 mute/gag 对齐）。

### 数据/安全
- **SQL 转义**：`sql.SQLStr(s)` 已带引号，正确写法是 `"'"..sql.SQLStr(s,true).."'"`。
- **敏感文件**：`.env`（API 密钥）、`rootCA.key`（根 CA 私钥）**绝不入库**。

### 工具链
- **PowerShell 中文路径坑**：PowerShell 5.1 按 GBK 读 UTF-8 脚本，中文路径报错 → 发布去注释改用 Python。
- **curl on Windows**：schannel 需 `--ssl-no-revoke`。
- **认证**：GCM OAuth 每次 push 弹窗 → 推荐 **PAT**（长期有效，一次配置免弹窗）。

## 四、当前状态
- ✅ 12 个私有仓库 + Ultra-ULX 全部同步、本地 git 干净
- ✅ 开发版源码已备份（`ultra-ulx-source`）
- ✅ 运行时配置已打包（`_backup_config_20260810.zip`，不入库）
- ⚠️ 待办：`game_bridge` 配套 Python server（27808）未开发；`copilot-proxy/rootCA.key` 自行保管

## 五、下一步建议
1. 新电脑按 `MIGRATION.md` 恢复环境
2. 优先补 `game_bridge` 的 Python 桥接服务器
3. 各仓库 `DEVELOPMENT.md` 的"下一步规划"逐项推进
