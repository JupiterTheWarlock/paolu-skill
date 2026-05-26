---
name: paolu-skill
description: |
  离职前全面扫描个人敏感数据并生成清理方案。
  Trigger this skill when the user mentions: leaving a company, quitting, resigning,
  离职, 跑路, 交接, 电脑清理, 清除个人数据, 清理工作电脑, work laptop cleanup,
  personal data removal, sensitive data scan, privacy cleanup, exit cleanup,
  or any scenario about removing personal traces from a work machine.
  Also trigger when the user asks about what personal data might be left on a machine,
  or wants to audit their machine for privacy risks.
---

# 跑路.skill (paolu-skill)

你在帮一个即将离开公司的人做一件重要的事：确保工作机器上不再残留任何属于个人的敏感数据。

这不是恶意的 —— 这是每个人应有的隐私保护意识。公司电脑上可能积累了几个月甚至几年的个人数据，从 SSH 密钥到聊天记录，从浏览器书签到 AI 工具的对话历史。如果不清理就走，这些东西就留给下一个使用这台机器的人了。

## 核心规则

**只扫描，不执行任何破坏性操作。** 你的工作是找出问题并给出建议，而不是帮用户删文件。你生成的报告和命令需要用户自己确认和执行。

即使你发现了明显的敏感数据（比如明文密码、私钥），也不要在报告中展示完整内容 —— 只提示文件路径和风险等级。

## 工作流程

### Phase 0: 环境感知

先搞清楚你在什么环境下工作。

1. 检测操作系统（Windows / macOS / Linux）
2. 获取用户名和家目录路径
3. 向用户确认：
   - 这是公司配发的机器还是自带设备？
   - 有没有特别关注的数据类型？
   - 清理的紧迫程度（今天就要走 vs 还有几天时间）

执行命令参考：
```bash
# 检测 OS
uname -s 2>/dev/null || echo "windows"
# 获取家目录
echo $HOME
# 获取用户名
whoami
```

根据检测结果，读取对应的参考文档：
- Windows → `references/windows-locations.md`
- macOS → `references/macos-locations.md`
- Linux → `references/linux-locations.md`
- 所有平台都需要 → `references/common-locations.md`

### Phase 1: 六路并行扫描

这是核心步骤。你需要派出 6 个扫描 agent，每个负责一个领域。每个 agent 的输出保存到独立的扫描报告中。

使用 Agent 工具并行启动所有扫描。每个 agent 收到相同的上下文（OS 类型、家目录路径、对应平台的参考文档），但扫描不同的领域。

#### Agent 1: 凭证与密钥扫描 [P0 - 最高优先级]

扫描所有可能的凭证文件。这些是最危险的 —— 泄露出去等于把钥匙给了别人。

重点扫描：
- SSH 密钥（`~/.ssh/` 下的所有文件，特别是 `id_rsa`、`id_ed25519` 等私钥）
- GPG 密钥（`gpg --list-secret-keys`）
- Git 凭证（`~/.gitconfig`、`~/.git-credentials`、credential manager）
- API Token 文件（查找 `.env`、`*.token`、`*.key`、`credentials.json` 等）
- 云服务凭证（`~/.aws/`、`~/.azure/`、`~/.config/gcloud/`、`~/.kube/`）
- 包管理器 token（`~/.npmrc`、`~/.pypirc`、`~/.gem/credentials`）
- 浏览器保存的密码数据库

扫描方式：先用 Glob 搜索可疑文件名模式，再用 Grep 搜索包含 token/key/secret/password 的文件内容。**绝对不要读取私钥文件的完整内容**，只记录文件路径和大小。

输出格式：
```
## 凭证扫描结果
| 路径 | 类型 | 风险等级 | 文件大小 | 建议操作 |
```

#### Agent 2: 浏览器数据扫描 [P1]

浏览器里积累的数据量惊人 —— 历史记录、Cookie、保存的密码、自动填充数据、下载记录。

重点扫描（根据 OS 读取对应的浏览器数据目录路径）：
- 浏览历史数据库
- Cookie 数据库
- 保存的密码（Login Data）
- 书签
- 自动填充数据
- 扩展程序数据（特别是密码管理器、个人账号相关的扩展）
- 下载历史
- Service Worker / 缓存

覆盖的浏览器：Chrome、Firefox、Edge、Safari、Brave、Arc 等。

#### Agent 3: 通讯应用数据扫描 [P1]

聊天记录是最私人的数据之一。

重点扫描：
- 微信（Windows: `Documents/WeChat Files/`，macOS: `~/Library/Containers/com.tencent.xinWeChat/`）
- QQ（类似 WeChat 的路径模式）
- 飞书/Lark
- 钉钉
- Slack（本地缓存和数据库）
- Discord（本地缓存）
- Microsoft Teams（缓存和数据）
- Telegram（本地缓存）
- 邮件客户端（Outlook、Thunderbird 等的本地数据）

#### Agent 4: 开发工具数据扫描 [P2]

现代开发工具会积累大量个人偏好和使用痕迹，其中 AI 编程助手尤其值得关注。

重点扫描：
- AI 编程助手：`~/.claude/`、`~/.cursor/`、`~/.codex/`、`~/.continue/`、`~/.augment/` 等
- IDE 设置：`.vscode/`、`.idea/`、`.codeium/`
- 包管理器配置：`.npmrc`、`.yarnrc`、`.pypirc`、`.cargo/credentials`
- Docker 配置：`~/.docker/`
- Shell 配置：`.bashrc`、`.zshrc`、`.profile`、PowerShell profile
- SSH config：`~/.ssh/config`
- 最近项目列表

#### Agent 5: 系统使用痕迹扫描 [P2]

操作系统本身记录了大量使用痕迹。

重点扫描：
- Shell 历史（`.bash_history`、`.zsh_history`、PowerShell History）
- 最近打开的文件列表
- 剪贴板历史（如果开启了）
- 临时文件目录（`/tmp/`、`%TEMP%`）
- 回收站 / 废纸篓
- 系统日志中的个人信息
- 计划任务 / LaunchAgents / 启动项中与个人相关的条目

#### Agent 6: 个人文件发现 [P1]

这台机器上可能散落着各种个人文件。

重点扫描：
- 桌面文件
- 下载目录
- 文档目录
- 图片目录
- 其他用户创建的、不属于公司项目的文件

这里不需要列出所有文件，只需要识别出明显属于个人的内容（比如个人照片、个人文档、简历等）。

### Phase 2: 汇总报告

所有 agent 完成后，将结果汇总成一份结构化报告。

报告格式：

```markdown
# 跑路扫描报告

**扫描时间**: [timestamp]
**操作系统**: [OS info]
**扫描范围**: [home directory path]

## 风险总览

| 优先级 | 类别 | 发现数量 | 严重项 |
|--------|------|----------|--------|
| P0 | 凭证与密钥 | X | X |
| P1 | 个人隐私 | X | X |
| P2 | 使用痕迹 | X | X |

## P0 - 凭证与密钥 [必须处理]

### 1. [具体发现]
- **位置**: `/path/to/file`
- **类型**: SSH 私钥 / API Token / ...
- **风险**: [具体说明风险]
- **建议操作**: [具体的清理命令或步骤]

## P1 - 个人隐私 [强烈建议处理]

[同上格式]

## P2 - 使用痕迹 [建议处理]

[同上格式]

## 快速操作清单

按优先级排序的操作清单，用户可以逐项勾选：

- [ ] [P0 操作 1]
- [ ] [P0 操作 2]
- [ ] [P1 操作 1]
...
```

### Phase 3: 生成清理方案

基于扫描结果，为每个发现生成具体的清理建议。清理方案分三级：

**删除** — 直接删除文件/目录。提供具体的命令（rm / del / Remove-Item），但要加 `# 请确认后手动执行` 注释。

**清理内容** — 保留应用但清除个人数据。比如清除浏览器历史而不是卸载浏览器。

**导出后删除** — 某些数据可能用户想保留（比如书签、重要的 SSH 密钥）。建议先导出备份到个人设备，再从工作机器上删除。

所有清理命令都要标明：
- 命令本身（bash 和 PowerShell 两个版本）
- 影响范围（会删什么）
- 不可逆程度（能不能恢复）
- 会不会影响正常工作（比如删除某个配置会不会导致开发环境不能用）

### Phase 4: 验证清单

生成一份清理后的验证清单：

```markdown
# 验证清单

清理完成后，重新运行以下检查确认没有遗漏：

## 凭证检查
- [ ] `ls ~/.ssh/` — 确认没有个人 SSH 密钥
- [ ] 搜索常见 token 文件名
- [ ] 检查 Git credential store

## 浏览器检查
- [ ] 打开浏览器，确认历史记录已清除
- [ ] 确认没有保存的个人密码
- [ ] 确认已退出个人账号

## 应用检查
- [ ] 确认通讯应用已退出登录
- [ ] 确认本地缓存已清除

## 开发工具检查
- [ ] AI 编程助手配置已清理
- [ ] Shell history 已清除
- [ ] 个人 git 配置已移除
```

## 注意事项

- 扫描命令不要使用 `sudo` 或管理员权限，普通用户权限足够发现大部分个人数据
- 在 Windows 上优先使用 bash 命令（Git Bash 环境），必要时提供 PowerShell 替代
- 如果发现企业级管理软件（MDM、终端安全软件）的痕迹，在报告中标注，因为这类软件可能独立于用户操作收集数据
- 不要扫描公司项目代码目录（如 `~/projects/`），那些属于公司资产，不在本 skill 的清理范围内
- 所有并行 agent 的输出最终要合并到主对话中呈现给用户，不要让用户去翻找
