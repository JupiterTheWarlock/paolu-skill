# Windows 数据位置参考

Windows 上的数据路径通常使用 `%USERPROFILE%` (如 `C:\Users\<username>`) 或 `%APPDATA%`、`%LOCALAPPDATA%` 等环境变量。在 Git Bash 中这些会被映射为 Unix 风格路径。

## 浏览器数据 [P1]

### Chrome
```
%LOCALAPPDATA%\Google\Chrome\User Data\Default\
├── History              # 浏览历史
├── Cookies              # Cookie 数据库
├── Login Data           # 保存的密码
├── Bookmarks            # 书签
├── Web Data             # 自动填充数据
├── Favicons             # 网站图标缓存
└── Extensions/          # 扩展程序数据
```

多 Profile 的情况：`Default` 可能还有 `Profile 1`、`Profile 2` 等。

### Firefox
```
%APPDATA%\Mozilla\Firefox\Profiles\<profile>.default-release\
├── places.sqlite        # 历史 + 书签
├── cookies.sqlite       # Cookie
├── logins.json          # 保存的密码
├── key4.db              # 密码加密密钥
├── formhistory.sqlite   # 表单历史
└── sessionstore.jsonlz4 # 会话恢复数据
```

### Edge
```
%LOCALAPPDATA%\Microsoft\Edge\User Data\Default\
（结构与 Chrome 相同）
```

### Brave
```
%LOCALAPPDATA%\BraveSoftware\Brave-Browser\User Data\Default\
（结构与 Chrome 相同）
```

## 通讯应用 [P1]

### 微信
```
%USERPROFILE%\Documents\WeChat Files\<wxid>\
├── Msg\                 # 聊天消息数据库
├── Image\               # 聊天图片
├── Video\               # 聊天视频
├── File\                # 接收的文件
├── Attachment\          # 附件
└── Backup\              # 备份数据
```

### QQ
```
%USERPROFILE%\Documents\Tencent Files\<QQ号>\
├── Image\               # 图片
├── Video\               # 视频
├── FileRecv\            # 接收的文件
└── Msg2.0.db            # 消息数据库（旧版）
```

### 飞书 / Lark
```
%APPDATA%\Lark\
%USERPROFILE%\AppData\Local\Bytedance\Lark\
```

### 钉钉
```
%USERPROFILE%\AppData\Roaming\DingTalk\
%USERPROFILE%\AppData\Local\DingTalk\
```

### Slack
```
%APPDATA%\Slack\
├── storage\             # 本地存储
├── Cache\               # 缓存
└── Cookies              # Cookie
```

### Discord
```
%APPDATA%\discord\
├── Cache\               # 缓存
├── Local Storage\       # 本地存储
└── session-store\       # 会话数据
```

### Microsoft Teams
```
%APPDATA%\Microsoft\Teams\
├── IndexedDB\           # 数据库
├── Cache\               # 缓存
├── Local Storage\       # 本地存储
└── blob_storage\        # 文件存储
```

### Telegram
```
%APPDATA%\Telegram Desktop\
├── tdata\               # 所有数据（聊天、文件、媒体）
└── D877F783D5D3EF8C\    # 加密数据目录
```

## 系统使用痕迹 [P2]

### PowerShell 历史
```powershell
# PSReadLine 历史记录
%APPDATA%\Microsoft\Windows\PowerShell\PSReadLine\ConsoleHost_history.txt
```

### 最近文件
```
%APPDATA%\Microsoft\Windows\Recent\
```

### 临时文件
```
%TEMP% = %USERPROFILE%\AppData\Local\Temp\
```

### 回收站
```
C:\$Recycle.Bin\<SID>\
```

### Windows 凭证管理器
```powershell
cmdkey /list
# 可能包含个人账户信息
```

### RDP 连接历史
```
HKCU:\Software\Microsoft\Terminal Server Client\Servers\
```

## 开发工具特有 [P2]

### VS Code
```
%APPDATA%\Code\
├── User\globalStorage\  # 扩展全局存储
├── User\settings.json   # 用户设置
├── User\snippets\       # 代码片段
└── User\history\        # 文件编辑历史
```

### JetBrains IDE
```
%APPDATA%\JetBrains\<Product><Version>\
├── config\              # 配置
├── system\caches\       # 缓存
└── system\localHistory\ # 本地历史
```

## 个人文件常见位置 [P1]

```
%USERPROFILE%\Desktop\       # 桌面
%USERPROFILE%\Downloads\     # 下载
%USERPROFILE%\Documents\     # 文档
%USERPROFILE%\Pictures\      # 图片
%USERPROFILE%\Videos\        # 视频
%USERPROFILE%\Music\         # 音乐
```
