#!/bin/bash

# Claude Code 任务完成通知脚本
# 自动检测当前终端，点击通知后跳转回来
#
# 支持终端: Cursor, Warp, iTerm2, VS Code, Terminal.app

# 获取项目名称
PROJECT_NAME=$(basename "$PWD" 2>/dev/null || echo "项目")

# 根据 TERM_PROGRAM 检测终端类型
case "$TERM_PROGRAM" in
    "WarpTerminal")
        TERMINAL_ID="dev.warp.Warp-Stable"
        ;;
    "iTerm.app")
        TERMINAL_ID="com.googlecode.iterm2"
        ;;
    "vscode")
        # vscode 可能是 Cursor 或 VS Code，优先检测 Cursor
        if pgrep -x "Cursor" > /dev/null; then
            TERMINAL_ID="com.todesktop.230313mzl4w4u92"
        else
            TERMINAL_ID="com.microsoft.VSCode"
        fi
        ;;
    "Apple_Terminal")
        TERMINAL_ID="com.apple.Terminal"
        ;;
    *)
        # 默认尝试激活 Cursor，如果没有就用 Terminal
        if pgrep -x "Cursor" > /dev/null; then
            TERMINAL_ID="com.todesktop.230313mzl4w4u92"
        else
            TERMINAL_ID="com.apple.Terminal"
        fi
        ;;
esac

# 发送通知，点击后激活对应终端
terminal-notifier \
    -title "Claude Code" \
    -subtitle "📁 $PROJECT_NAME" \
    -message "任务已完成！点击查看结果" \
    -sound "Glass" \
    -activate "$TERMINAL_ID" \
    -timeout 10

exit 0
