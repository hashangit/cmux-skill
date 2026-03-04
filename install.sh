#!/bin/bash
# cmux Skill Installer for Claude Code
# Usage: ./install.sh [--uninstall]

set -e

UNINSTALL=false
if [ "$1" = "--uninstall" ]; then
    UNINSTALL=true
fi

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
CLAUDE_DIR="$HOME/.claude"
SKILL_NAME="using-cmux"
COMMAND_NAME="cmux.md"

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${YELLOW}cmux Skill Installer${NC}"
echo ""

if [ "$UNINSTALL" = true ]; then
    echo "Uninstalling..."

    # Remove skill
    if [ -d "$CLAUDE_DIR/skills/$SKILL_NAME" ]; then
        rm -rf "$CLAUDE_DIR/skills/$SKILL_NAME"
        echo -e "  ${GREEN}✓${NC} Removed skill: $SKILL_NAME"
    else
        echo -e "  ${YELLOW}○${NC} Skill not installed: $SKILL_NAME"
    fi

    # Remove command
    if [ -f "$CLAUDE_DIR/commands/$COMMAND_NAME" ]; then
        rm -f "$CLAUDE_DIR/commands/$COMMAND_NAME"
        echo -e "  ${GREEN}✓${NC} Removed command: $COMMAND_NAME"
    else
        echo -e "  ${YELLOW}○${NC} Command not installed: $COMMAND_NAME"
    fi

    echo ""
    echo -e "${GREEN}Uninstall complete.${NC}"
    exit 0
fi

echo "Installing..."

# Create directories if needed
mkdir -p "$CLAUDE_DIR/skills/$SKILL_NAME"
mkdir -p "$CLAUDE_DIR/commands"

# Install skill
if [ -d "$SCRIPT_DIR/.claude/skills/$SKILL_NAME" ]; then
    cp -r "$SCRIPT_DIR/.claude/skills/$SKILL_NAME"/* "$CLAUDE_DIR/skills/$SKILL_NAME/"
    echo -e "  ${GREEN}✓${NC} Installed skill: $SKILL_NAME"
else
    echo -e "  ${RED}✗${NC} Skill source not found: $SCRIPT_DIR/.claude/skills/$SKILL_NAME"
    exit 1
fi

# Install command
if [ -f "$SCRIPT_DIR/.claude/commands/$COMMAND_NAME" ]; then
    cp "$SCRIPT_DIR/.claude/commands/$COMMAND_NAME" "$CLAUDE_DIR/commands/"
    echo -e "  ${GREEN}✓${NC} Installed command: $COMMAND_NAME"
else
    echo -e "  ${RED}✗${NC} Command source not found: $SCRIPT_DIR/.claude/commands/$COMMAND_NAME"
    exit 1
fi

echo ""
echo -e "${GREEN}Installation complete!${NC}"
echo ""
echo "Installed to:"
echo "  - $CLAUDE_DIR/skills/$SKILL_NAME/SKILL.md"
echo "  - $CLAUDE_DIR/commands/$COMMAND_NAME"
echo ""
echo "Usage:"
echo "  - The skill activates automatically when CMUX_* env vars are detected"
echo "  - Type /cmux in Claude Code to get cmux help"
echo ""
echo "To uninstall: ./install.sh --uninstall"
