#!/bin/bash

# Claude Code Task Completion Notification Script
# Auto-detects terminal and activates it when notification is clicked
#
# Supported terminals: Cursor, Warp, iTerm2, VS Code, Terminal.app

# Get project name from current directory
PROJECT_NAME=$(basename "$PWD" 2>/dev/null || echo "Project")

# Detect terminal type based on TERM_PROGRAM environment variable
case "$TERM_PROGRAM" in
    "WarpTerminal")
        TERMINAL_APP="Warp"
        ;;
    "iTerm.app")
        TERMINAL_APP="iTerm"
        ;;
    "vscode")
        # Could be Cursor or VS Code, prioritize Cursor if running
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
        # Default: try Cursor if running, otherwise Terminal
        if pgrep -x "Cursor" > /dev/null; then
            TERMINAL_APP="Cursor"
        else
            TERMINAL_APP="Terminal"
        fi
        ;;
esac

# Send notification using terminal-notifier
# -execute: runs command when notification is clicked (more reliable than -activate)
terminal-notifier \
    -title "Claude Code" \
    -subtitle "📁 $PROJECT_NAME" \
    -message "Task completed! Click to view" \
    -sound "Glass" \
    -execute "osascript -e 'tell application \"$TERMINAL_APP\" to activate'" \
    -timeout 10

exit 0
