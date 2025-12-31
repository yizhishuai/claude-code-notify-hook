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
        TERMINAL_APP="Warp"
        ;;
    "iTerm.app")
        TERMINAL_APP="iTerm"
        ;;
    "vscode")
        # vscode 可能是 Cursor 或 VS Code，优先检测 Cursor
        if pgrep -x "Cursor" > /dev/null; then
            TERMINAL_APP="Cursor"
        else
            TERMINAL_APP="Visual Studio Code"
        fi
        ;;
    "Apple_Terminal")
        TERMINAL_APP="Terminal"
        ;;
    *)
        # 默认尝试激活 Cursor，如果没有就用 Terminal
        if pgrep -x "Cursor" > /dev/null; then
            TERMINAL_APP="Cursor"
        else
            TERMINAL_APP="Terminal"
        fi
        ;;
esac

# 发送通知，点击后激活对应终端
# -execute: 点击时执行命令（比 -activate 更可靠）
terminal-notifier \
    -title "Claude Code" \
    -subtitle "📁 $PROJECT_NAME" \
    -message "任务已完成！点击查看结果" \
    -sound "Glass" \
    -execute "osascript -e 'tell application \"$TERMINAL_APP\" to activate'" \
    -timeout 10

exit 0
