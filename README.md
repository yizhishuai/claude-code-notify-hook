# Claude Code Notify Hook

[English](#english) | [中文](#中文)

---

## English

Automatically get notified when Claude Code completes a task, with one-click jump back to your terminal.

### Features

- System notification when Claude Code stops or completes
- **Click notification to jump back to your terminal** (Cursor / Warp / iTerm2 / VS Code / Terminal)
- Auto-detects which terminal you're using
- Shows project name in notification
- Plays "Glass" sound

### Preview

```
┌──────────────────────────────────────┐
│ Claude Code                          │
│ 📁 my-project                        │
│ Task completed! Click to view        │
└──────────────────────────────────────┘
```

### Quick Install

```bash
# One-line install
curl -fsSL https://raw.githubusercontent.com/yizhishuai/claude-code-notify-hook/main/install.sh | bash
```

Or manually:

```bash
# 1. Install terminal-notifier (macOS)
brew install terminal-notifier

# 2. Create hooks directory
mkdir -p ~/.claude/hooks

# 3. Download script
curl -o ~/.claude/hooks/notify-task-complete.sh \
  https://raw.githubusercontent.com/yizhishuai/claude-code-notify-hook/main/notify-task-complete.sh
chmod +x ~/.claude/hooks/notify-task-complete.sh

# 4. Add to Claude Code settings
# Edit ~/.claude/settings.json and add hooks config
```

### Configuration

Add to `~/.claude/settings.json`:

```json
{
  "hooks": {
    "Stop": [
      {
        "matcher": "",
        "hooks": [
          {
            "type": "command",
            "command": "~/.claude/hooks/notify-task-complete.sh"
          }
        ]
      }
    ],
    "Notification": [
      {
        "matcher": "",
        "hooks": [
          {
            "type": "command",
            "command": "~/.claude/hooks/notify-task-complete.sh"
          }
        ]
      }
    ]
  }
}
```

### Supported Terminals

| Terminal | Auto-detected | Click to activate |
|----------|---------------|-------------------|
| Cursor | ✅ | ✅ |
| Warp | ✅ | ✅ |
| iTerm2 | ✅ | ✅ |
| VS Code | ✅ | ✅ |
| Terminal.app | ✅ | ✅ |

---

## 中文

Claude Code 任务完成时自动弹窗提醒，点击通知一键跳转回终端。

### 功能特点

- Claude Code 停止或完成任务时系统通知
- **点击通知跳转回对应终端**（Cursor / Warp / iTerm2 / VS Code / Terminal）
- 自动检测当前使用的终端
- 通知显示项目名称
- 播放 "Glass" 提示音

### 效果预览

```
┌──────────────────────────────────────┐
│ Claude Code                          │
│ 📁 my-project                        │
│ 任务已完成！点击查看结果               │
└──────────────────────────────────────┘
```

### 快速安装

```bash
# 一键安装
curl -fsSL https://raw.githubusercontent.com/yizhishuai/claude-code-notify-hook/main/install.sh | bash
```

或手动安装：

```bash
# 1. 安装 terminal-notifier (macOS)
brew install terminal-notifier

# 2. 创建 hooks 目录
mkdir -p ~/.claude/hooks

# 3. 下载脚本
curl -o ~/.claude/hooks/notify-task-complete.sh \
  https://raw.githubusercontent.com/yizhishuai/claude-code-notify-hook/main/notify-task-complete.sh
chmod +x ~/.claude/hooks/notify-task-complete.sh

# 4. 配置 Claude Code settings
# 编辑 ~/.claude/settings.json 添加 hooks 配置
```

### 配置说明

在 `~/.claude/settings.json` 中添加：

```json
{
  "hooks": {
    "Stop": [
      {
        "matcher": "",
        "hooks": [
          {
            "type": "command",
            "command": "~/.claude/hooks/notify-task-complete.sh"
          }
        ]
      }
    ],
    "Notification": [
      {
        "matcher": "",
        "hooks": [
          {
            "type": "command",
            "command": "~/.claude/hooks/notify-task-complete.sh"
          }
        ]
      }
    ]
  }
}
```

### Hook 类型说明

| Hook 类型 | 触发时机 |
|----------|---------|
| `Stop` | Claude Code 停止运行时（任务完成、手动停止、出错等） |
| `Notification` | Claude Code 发送通知时 |

### 支持的终端

| 终端 | 自动检测 | 点击跳转 |
|------|---------|---------|
| Cursor | ✅ | ✅ |
| Warp | ✅ | ✅ |
| iTerm2 | ✅ | ✅ |
| VS Code | ✅ | ✅ |
| Terminal.app | ✅ | ✅ |

### 自定义

#### 修改提示音

编辑 `notify-task-complete.sh`，修改 `-sound` 参数：

| 提示音 | 风格 |
|-------|------|
| `Glass` | 清脆玻璃声（默认） |
| `Ping` | 短促提示音 |
| `Pop` | 气泡声 |
| `Hero` | 英雄凯旋 |
| `Submarine` | 潜艇声纳 |

#### 修改通知文案

编辑脚本中的 `-title`、`-subtitle`、`-message` 参数。

### 常见问题

**Q: 点击通知没有跳转到终端？**

检查 `terminal-notifier` 是否安装：`which terminal-notifier`

**Q: 通知没有声音？**

检查系统是否静音，或修改脚本中的 `-sound` 参数。

**Q: 如何查看脚本执行日志？**

在脚本开头添加：
```bash
echo "$(date): Hook triggered, TERM_PROGRAM=$TERM_PROGRAM" >> ~/.claude/hooks/hook.log
```

### License

MIT
