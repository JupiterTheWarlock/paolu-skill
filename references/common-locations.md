# 跨平台通用数据位置

以下路径在所有主流操作系统上都需要检查。`~` 代表用户家目录。

## 凭证与密钥 [P0]

| 路径 | 说明 | 常见文件 |
|------|------|----------|
| `~/.ssh/` | SSH 密钥 | `id_rsa`, `id_ed25519`, `id_ecdsa`, `*.pem`, `config`, `known_hosts` |
| `~/.gnupg/` | GPG 密钥环 | `secring.gpg`, `private-keys-v1.d/` |
| `~/.gitconfig` | Git 全局配置 | 可能包含 user.name, user.email, credential helper |
| `~/.git-credentials` | Git 明文凭证 | 每行一个 `https://user:pass@host` |
| `~/.npmrc` | npm 配置 | 可能包含 `_authToken` |
| `~/.pypirc` | PyPI 配置 | 可能包含 API token |
| `~/.gem/credentials` | RubyGems 凭证 | |
| `~/.cargo/credentials` | crates.io 凭证 | |
| `~/.docker/` | Docker 配置 | `config.json` 中可能包含 registry auth |
| `~/.kube/` | Kubernetes 配置 | `config` 中包含集群凭证 |
| `~/.aws/` | AWS CLI 凭证 | `credentials`, `config` |
| `~/.azure/` | Azure CLI | `accessTokens.json`, `azureProfile.json` |
| `~/.config/gcloud/` | GCP 凭证 | `credentials.db`, `access_tokens.db` |
| `~/.terraform.d/` | Terraform 凭证 | `credentials.tfrc.json` |

## 通配搜索模式

用 Glob 和 Grep 搜索以下模式可以覆盖大部分凭证文件：

### 文件名模式
```
**/.env
**/.env.*
**/credentials*
**/secrets*
**/*.pem
**/*.key
**/*.p12
**/*.pfx
**/token*
**/access_token*
**/service-account*.json
**/.netrc
```

### 内容模式（Grep 搜索）
```
PRIVATE KEY
BEGIN RSA
BEGIN OPENSSH
api_key
api_secret
access_token
secret_key
password
credentials
Bearer
```

## 开发工具 AI 助手 [P2]

| 路径 | 说明 |
|------|------|
| `~/.claude/` | Claude Code 配置、对话历史、记忆文件 |
| `~/.cursor/` | Cursor IDE 配置和对话 |
| `~/.codex/` | OpenAI Codex CLI 配置 |
| `~/.continue/` | Continue.dev 配置 |
| `~/.augment/` | Augment Code 配置 |
| `~/.codeium/` | Codeium/Windsurf 配置 |
| `~/.aider*` | Aider.chat 配置 |
| `~/.copilot/` | GitHub Copilot 配置 |
| `~/.tabby/` | Tabby 配置 |

## Shell 历史 [P2]

| 路径 | 说明 |
|------|------|
| `~/.bash_history` | Bash 命令历史 |
| `~/.zsh_history` | Zsh 命令历史 |
| `~/.python_history` | Python REPL 历史 |
| `~/.node_repl_history` | Node.js REPL 历史 |
| `~/.mysql_history` | MySQL 命令历史 |
| `~/.psql_history` | PostgreSQL 命令历史 |

## 包管理器配置 [P2]

| 路径 | 说明 |
|------|------|
| `~/.npmrc` | npm 配置 |
| `~/.yarnrc` | Yarn 配置 |
| `~/.pip/pip.conf` | pip 配置 |
| `~/.condarc` | Conda 配置 |
| `~/.m2/settings.xml` | Maven 配置 |
| `~/.gradle/gradle.properties` | Gradle 配置 |
