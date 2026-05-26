# macOS 数据位置参考

macOS 上的用户数据通常分布在 `~/Library/` 的各个子目录中。

## 浏览器数据 [P1]

### Chrome
```
~/Library/Application Support/Google/Chrome/Default/
├── History
├── Cookies
├── Login Data
├── Bookmarks
├── Web Data
└── Extensions/
```

### Firefox
```
~/Library/Application Support/Firefox/Profiles/<profile>.default-release/
├── places.sqlite
├── cookies.sqlite
├── logins.json
├── key4.db
└── formhistory.sqlite
```

### Safari
```
~/Library/Safari/
├── History.db
├── Bookmarks.plist
├── Form Values
└── LastSession.plist

~/Library/Cookies/
└── Cookies.binarycookies
```

### Edge
```
~/Library/Application Support/Microsoft Edge/Default/
```

### Arc
```
~/Library/Application Support/Arc/User Data/Default/
```

## 通讯应用 [P1]

### 微信
```
~/Library/Containers/com.tencent.xinWeChat/
├── Data/Library/Application Support/com.tencent.xinWeChat/<version>/<wxid>/
│   ├── Message/
│   ├── Image/
│   ├── Video/
│   └── File/
```

### QQ
```
~/Library/Containers/com.tencent.qq/
```

### 飞书 / Lark
```
~/Library/Application Support/Lark/
~/Library/Containers/com.bytedance.lark/
```

### 钉钉
```
~/Library/Application Support/DingTalk/
~/Library/Containers/com.alibaba.DingTalkMac/
```

### Slack
```
~/Library/Application Support/Slack/
```

### Discord
```
~/Library/Application Support/discord/
```

### Telegram
```
~/Library/Application Support/Telegram/
└── tdata/
```

### Apple Messages (iMessage)
```
~/Library/Messages/
├── chat.db
└── Attachments/
```

## 系统使用痕迹 [P2]

### Shell 历史
```
~/.bash_history
~/.zsh_history
~/.zsh_sessions/
```

### 最近项目
```
~/Library/Application Support/com.apple.sharedfilelist/
```

### 临时文件
```
/tmp/
/var/folders/
```

### 废纸篓
```
~/.Trash/
```

### LaunchAgents
```
~/Library/LaunchAgents/
```

### 钥匙串 (Keychain)
```
~/Library/Keychains/
```

## 开发工具特有 [P2]

### VS Code
```
~/Library/Application Support/Code/
├── User/globalStorage/
├── User/settings.json
├── User/snippets/
└── User/history/
```

### JetBrains IDE
```
~/Library/Application Support/JetBrains/<Product><Version>/
~/Library/Caches/JetBrains/<Product><Version>/
```

### Xcode
```
~/Library/Developer/Xcode/
├── UserData/
├── DerivedData/
└── iOS Device Logs/
```

## 个人文件常见位置 [P1]

```
~/Desktop/
~/Downloads/
~/Documents/
~/Pictures/
~/Movies/
~/Music/
```
