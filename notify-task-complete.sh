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
        TERMINAL_ID="dev.warp.Warp-Stable"
        ;;
    "iTerm.app")
        TERMINAL_ID="com.googlecode.iterm2"
        ;;
    "vscode")
        # Could be Cursor or VS Code, prioritize Cursor if running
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
        # Default: try Cursor if running, otherwise Terminal
        if pgrep -x "Cursor" > /dev/null; then
            TERMINAL_ID="com.todesktop.230313mzl4w4u92"
        else
            TERMINAL_ID="com.apple.Terminal"
        fi
        ;;
esac

# Send notification using terminal-notifier
# -activate: activates the specified app when notification is clicked
terminal-notifier \
    -title "Claude Code" \
    -subtitle "📁 $PROJECT_NAME" \
    -message "Task completed! Click to view" \
    -sound "Glass" \
    -activate "$TERMINAL_ID" \
    -timeout 10

exit 0
