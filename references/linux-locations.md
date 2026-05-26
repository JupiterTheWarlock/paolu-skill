# Linux 数据位置参考

Linux 发行版众多，但大多数遵循 XDG Base Directory 规范。

## 浏览器数据 [P1]

### Chrome
```
~/.config/google-chrome/Default/
├── History
├── Cookies
├── Login Data
├── Bookmarks
├── Web Data
└── Extensions/
```

### Firefox
```
~/.mozilla/firefox/<profile>.default-release/
├── places.sqlite
├── cookies.sqlite
├── logins.json
├── key4.db
└── formhistory.sqlite
```

### Chromium
```
~/.config/chromium/Default/
```

### Brave
```
~/.config/BraveSoftware/Brave-Browser/Default/
```

## 通讯应用 [P1]

### 微信 (Linux 原生)
```
~/Documents/WeChat Files/<wxid>/
~/.config/wechat/
```

### QQ (Linux)
```
~/.config/QQ/
~/Documents/Tencent Files/
```

### 飞书 / Lark
```
~/.config/Lark/
~/.config/bytedance-lark/
```

### 钉钉
```
~/.config/DingTalk/
```

### Slack
```
~/.config/Slack/
```

### Discord
```
~/.config/discord/
```

### Telegram
```
~/.local/share/TelegramDesktop/tdata/
```

## 系统使用痕迹 [P2]

### Shell 历史
```
~/.bash_history
~/.zsh_history
~/.python_history
~/.node_repl_history
~/.lesshst
~/.mysql_history
~/.psql_history
~/.rediscli_history
```

### XDG 标准目录
```
~/.local/share/         # 用户数据（XDG_DATA_HOME）
~/.config/              # 配置文件（XDG_CONFIG_HOME）
~/.cache/               # 缓存（XDG_CACHE_HOME）
~/.local/state/         # 状态数据（XDG_STATE_HOME）
```

### 最近文件
```
~/.local/share/recently-used.xbel
```

### 临时文件
```
/tmp/
/var/tmp/
```

### 回收站
```
~/.local/share/Trash/
├── files/
└── info/
```

### systemd 用户服务
```
~/.config/systemd/user/
```

### SSH Agent
```bash
ssh-add -l    # 检查已加载的密钥
```

## 开发工具特有 [P2]

### VS Code
```
~/.config/Code/
├── User/globalStorage/
├── User/settings.json
├── User/snippets/
└── User/history/
```

### JetBrains IDE
```
~/.config/JetBrains/<Product><Version>/
~/.cache/JetBrains/<Product><Version>/
~/.local/share/JetBrains/<Product><Version>/
```

### Docker
```
~/.docker/
├── config.json
└── daemon.json
```

## 包管理器和工具配置 [P2]

```
~/.npmrc
~/.yarnrc
~/.pip/pip.conf
~/.condarc
~/.m2/settings.xml
~/.gradle/gradle.properties
~/.ivy2/.credentials
~/.sbt/.credentials
~/.config/gcloud/
~/.aws/
~/.azure/
~/.kube/
~/.terraform.d/
```

## 个人文件常见位置 [P1]

```
~/Desktop/
~/Downloads/
~/Documents/
~/Pictures/
~/Videos/
~/Music/
```

## Linux 特有检查项

### Crontab
```bash
crontab -l
```

### GPG 密钥
```bash
gpg --list-secret-keys
```

### 环境变量中的敏感信息
```bash
env | grep -iE '(key|token|secret|password|api|credential|auth)'
```
