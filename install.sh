#!/bin/bash

# Claude Code Notify Hook - Installation Script
# https://github.com/yizhishuai/claude-code-notify-hook

set -e

echo "🔔 Installing Claude Code Notify Hook..."
echo ""

# Check if macOS
if [[ "$OSTYPE" != "darwin"* ]]; then
    echo "❌ This script only supports macOS"
    exit 1
fi

# Check/install terminal-notifier
if ! command -v terminal-notifier &> /dev/null; then
    echo "📦 Installing terminal-notifier..."
    if command -v brew &> /dev/null; then
        brew install terminal-notifier
    else
        echo "❌ Homebrew not found. Please install terminal-notifier manually:"
        echo "   brew install terminal-notifier"
        exit 1
    fi
else
    echo "✅ terminal-notifier already installed"
fi

# Create hooks directory
echo "📁 Creating hooks directory..."
mkdir -p ~/.claude/hooks

# Download notification script
echo "📥 Downloading notification script..."
SCRIPT_URL="https://raw.githubusercontent.com/user/claude-code-notify-hook/main/notify-task-complete.sh"
curl -fsSL -o ~/.claude/hooks/notify-task-complete.sh "$SCRIPT_URL" 2>/dev/null || {
    # Fallback: create script directly if download fails
    cat > ~/.claude/hooks/notify-task-complete.sh << 'SCRIPT'
#!/bin/bash
PROJECT_NAME=$(basename "$PWD" 2>/dev/null || echo "Project")
case "$TERM_PROGRAM" in
    "WarpTerminal") TERMINAL_ID="dev.warp.Warp-Stable" ;;
    "iTerm.app") TERMINAL_ID="com.googlecode.iterm2" ;;
    "vscode")
        if pgrep -x "Cursor" > /dev/null; then
            TERMINAL_ID="com.todesktop.230313mzl4w4u92"
        else
            TERMINAL_ID="com.microsoft.VSCode"
        fi ;;
    "Apple_Terminal") TERMINAL_ID="com.apple.Terminal" ;;
    *)
        if pgrep -x "Cursor" > /dev/null; then
            TERMINAL_ID="com.todesktop.230313mzl4w4u92"
        else
            TERMINAL_ID="com.apple.Terminal"
        fi ;;
esac
terminal-notifier -title "Claude Code" -subtitle "📁 $PROJECT_NAME" -message "Task completed! Click to view" -sound "Glass" -activate "$TERMINAL_ID" -timeout 10
exit 0
SCRIPT
}
chmod +x ~/.claude/hooks/notify-task-complete.sh
echo "✅ Script installed at ~/.claude/hooks/notify-task-complete.sh"

# Update settings.json
SETTINGS_FILE="$HOME/.claude/settings.json"
echo "⚙️  Configuring Claude Code settings..."

if [ -f "$SETTINGS_FILE" ]; then
    # Check if hooks already configured
    if grep -q "notify-task-complete.sh" "$SETTINGS_FILE" 2>/dev/null; then
        echo "✅ Hooks already configured in settings.json"
    else
        echo "⚠️  settings.json exists. Please manually add hooks config:"
        echo ""
        echo '  "hooks": {'
        echo '    "Stop": [{"matcher": "", "hooks": [{"type": "command", "command": "~/.claude/hooks/notify-task-complete.sh"}]}],'
        echo '    "Notification": [{"matcher": "", "hooks": [{"type": "command", "command": "~/.claude/hooks/notify-task-complete.sh"}]}]'
        echo '  }'
        echo ""
    fi
else
    # Create new settings.json
    cat > "$SETTINGS_FILE" << 'JSON'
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
JSON
    echo "✅ Created ~/.claude/settings.json with hooks config"
fi

# Test notification
echo ""
echo "🧪 Testing notification..."
~/.claude/hooks/notify-task-complete.sh

echo ""
echo "✅ Installation complete!"
echo ""
echo "📝 Summary:"
echo "   - Script: ~/.claude/hooks/notify-task-complete.sh"
echo "   - Config: ~/.claude/settings.json"
echo ""
echo "🎉 You will now receive notifications when Claude Code completes!"
