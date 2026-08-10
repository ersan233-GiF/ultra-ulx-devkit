# 迁移指南 — 新电脑恢复开发环境

> 适用于从旧电脑搬迁到新电脑继续 GMod/Lua/AI 开发。所有代码已同步到 GitHub。

## 一、克隆所有仓库（新电脑 git bash 执行）

```bash
mkdir -p ~/dev/gmod && cd ~/dev/gmod

# GMod 自研插件（私有）
git clone https://github.com/ersan233-GiF/gmod-lidar-core.git
git clone https://github.com/ersan233-GiF/gmod-lidar-server.git
git clone https://github.com/ersan233-GiF/gmod-data-crawler.git
git clone https://github.com/ersan233-GiF/gmod-game-bridge.git
git clone https://github.com/ersan233-GiF/gmod-ai-hud.git
git clone https://github.com/ersan233-GiF/gmod-scanner.git
git clone https://github.com/ersan233-GiF/gmod-test-autorun.git

# AI 工具（私有）
git clone https://github.com/ersan233-GiF/vision-proxy.git
git clone https://github.com/ersan233-GiF/gmod-yolo-model.git

# Ultra ULX（公开）
git clone https://github.com/ersan233-GiF/Ultra-ULX.git
git clone https://github.com/ersan233-GiF/ultra-ulx-devkit.git

# Ultra ULX 开发版源码（私有，带注释，继续开发用）
git clone https://github.com/ersan233-GiF/ultra-ulx-source.git
```

> 私有仓库 clone 需要认证（见下文"凭据"）。

## 二、安装到 GMod（插件放置）

```bash
# GMod 插件目录：<GarrysMod 安装目录>/garrysmod/addons/
# 把 gmod-lidar-core、gmod-data-crawler、gmod-game-bridge、gmod-ai-hud、
#     gmod-scanner、gmod-test-autorun、Ultra ULX/Ultra ULX 放入 addons/
```

## 三、环境配置

### 3.1 GitHub 凭据（一次性）
1. 生成 PAT：https://github.com/settings/tokens → Generate new token (classic) → 勾选 `repo,gist,workflow` → 有效期最长
2. git bash 执行：
   ```bash
   git config --global user.name "ersan233-GiF"
   git config --global user.email "ersan233-GiF@users.noreply.github.com"
   printf "protocol=https\nhost=github.com\nusername=ersan233-GiF\npassword=<你的PAT>" | git credential approve
   ```
   > 用 PAT 后 push 不再每次弹浏览器授权（旧电脑的 OAuth 弹窗问题）。

### 3.2 Python（lidar-server / vision-proxy）
```bash
# 安装 Python 3.10+
pip install -r <repo>/requirements.txt   # 各 Python 仓库都有
```

### 3.3 VS Code + 扩展
```bash
code --install-extension pollux.gmod-glua-ls
code --install-extension sumneko.lua
code --install-extension johnnymorganz.stylua
code --install-extension eamodio.gitlens
code --install-extension github.vscode-pull-request-github
code --install-extension mhutchie.git-graph
code --install-extension ms-python.python
code --install-extension ms-python.vscode-pylance
```
> GLuaLS 配置直接用本仓库的 `.luarc.json` / `.vscode/`。

### 3.4 GLuaLS / 项目配置
- 把本仓库 `.luarc.json`、`.editorconfig`、`.vscode/` 复制到各 Lua 项目根。

## 四、敏感文件 / 运行时配置（迁移时手动复制，不入库）

### 4.1 敏感文件
| 文件 | 说明 |
|------|------|
| `garrysmod/vision-proxy/.env` | 真实 API 密钥（DeepSeek/视觉），clone 后需重建 |
| `garrysmod/copilot-proxy/rootCA.key` | 根 CA 私钥，谨慎保管 |

### 4.2 服务器运行时配置（已打包备份）
旧电脑已打包为 `E:\steam\steamapps\common\GarrysMod\_backup_config_20260810.zip`（约 2MB，含）：
- `data/ultra_ulx/` — Ultra ULX 配置（MOTD / 封禁原因 / 广播 / 投票地图 / 沙盒限制 / 语言等）
- `data/ulib/` — **用户组与用户权限**（groups.txt 及备份）
- `cfg/` — 服务器配置（config.cfg / mapcycle.txt / mount.cfg 等）
- `settings/` — 客户端/服务器设置

> 迁移：把 zip 复制到新电脑，按原路径解压回 `garrysmod/` 下（**先关游戏**）。
> 其他 `data/` 内容（actmod/easychat 等第三方插件数据）按需一并复制。

## 五、迁移后首次检查清单
- [ ] 所有仓库 clone 成功且 `git pull` 无冲突
- [ ] PAT 配置后 `git push` 免弹窗
- [ ] GMod 启动后各 addon 正常加载（控制台无报错）
- [ ] `lidar-server` 的 `python server.py` 能启动（端口 21384）
- [ ] `vision-proxy` 的 `.env` 已重建密钥

## 六、开发工作流（简版）
1. 改代码（用 GLuaLS 查错）→ 本地测试 → `git commit` → `git push`
2. Ultra ULX 发布：改版本号 → `strip_comments.py` 去注释 → 打包 → Release
3. 详见各仓库 `README.md` / `DEVELOPMENT.md`
