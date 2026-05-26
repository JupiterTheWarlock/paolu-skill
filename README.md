# paolu-skill

> 跑路.skill — 离职前全面扫描个人敏感数据的 Agent Skill

## 这是什么

一个 [Agent Skill](https://agentskills.io)，帮助你在离职前全面扫描工作电脑上的个人敏感数据，生成结构化报告和清理建议。

**只扫描，不执行任何删除操作。** 安全第一。

## 为什么需要

当你离开一家公司时，工作电脑上可能积累了大量个人数据：

- SSH 密钥、API Token、云服务凭证
- 浏览器历史、Cookie、保存的密码
- 微信/QQ/飞书等通讯应用的聊天记录
- AI 编程助手的对话历史（Claude Code、Cursor、Copilot 等）
- Shell 命令历史、环境变量中的密钥

如果不清理，这些数据会留在机器上，下一个使用者可能拿到你的"钥匙"。

## 功能

- **跨平台**：Windows、macOS、Linux
- **六路并行扫描**：凭证密钥、浏览器数据、通讯应用、开发工具、系统痕迹、个人文件
- **优先级分类**：P0（凭证）> P1（隐私）> P2（痕迹）
- **只读扫描**：绝不自动删除任何文件
- **结构化报告**：清晰的发现列表 + 可操作的清理建议

## 安装

```bash
# 使用 skills CLI 安装
npx skills add JupiterTheWarlock/paolu-skill

# 或手动安装到 Claude Code
git clone https://github.com/JupiterTheWarlock/paolu-skill ~/.claude/skills/paolu-skill
```

## 使用

在 Claude Code 中直接说：

```
我要离职了，帮我扫描一下电脑上的个人数据
```

或：

```
帮我检查这台机器上有没有残留的个人敏感信息
```

## 扫描范围

| 优先级 | 类别 | 示例 |
|--------|------|------|
| P0 | 凭证与密钥 | SSH 密钥、API Token、云服务凭证、Git 凭证 |
| P1 | 个人隐私 | 浏览器历史、聊天记录、个人文件 |
| P2 | 使用痕迹 | Shell 历史、IDE 配置、AI 助手数据 |

## 项目结构

```
paolu-skill/
├── SKILL.md                     # Skill 定义
├── references/                  # 各平台数据位置参考
│   ├── common-locations.md
│   ├── windows-locations.md
│   ├── macos-locations.md
│   └── linux-locations.md
├── scripts/                     # 辅助扫描脚本
│   ├── scan_secrets.sh
│   └── scan_browser.sh
└── README.md
```

## 许可证

MIT
