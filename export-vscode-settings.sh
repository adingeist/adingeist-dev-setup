#!/bin/bash

# Script to export your current VSCode settings to this repository

set -e

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
VSCODE_USER_DIR="$HOME/Library/Application Support/Code/User"
VSCODE_DIR="$SCRIPT_DIR/vscode"

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}📤 Exporting VSCode settings...${NC}\n"

# Create vscode directory if it doesn't exist
mkdir -p "$VSCODE_DIR"

# Export settings.json
if [ -f "$VSCODE_USER_DIR/settings.json" ]; then
    cp "$VSCODE_USER_DIR/settings.json" "$VSCODE_DIR/settings.json"
    echo -e "${GREEN}✅ Exported settings.json${NC}"
else
    echo -e "${YELLOW}⚠️  No settings.json found${NC}"
fi

# Export keybindings.json
if [ -f "$VSCODE_USER_DIR/keybindings.json" ]; then
    cp "$VSCODE_USER_DIR/keybindings.json" "$VSCODE_DIR/keybindings.json"
    echo -e "${GREEN}✅ Exported keybindings.json${NC}"
else
    echo -e "${YELLOW}⚠️  No keybindings.json found${NC}"
fi

# Export snippets directory
if [ -d "$VSCODE_USER_DIR/snippets" ] && [ "$(ls -A $VSCODE_USER_DIR/snippets)" ]; then
    cp -r "$VSCODE_USER_DIR/snippets" "$VSCODE_DIR/"
    echo -e "${GREEN}✅ Exported snippets directory${NC}"
else
    echo -e "${YELLOW}⚠️  No snippets directory found${NC}"
fi

# Export extensions list
if command -v code &> /dev/null; then
    code --list-extensions | jq -R . | jq -s . > "$VSCODE_DIR/extensions.json" 2>/dev/null || \
    code --list-extensions > "$VSCODE_DIR/extensions.txt" 2>/dev/null
    if [ -f "$VSCODE_DIR/extensions.json" ] || [ -f "$VSCODE_DIR/extensions.txt" ]; then
        echo -e "${GREEN}✅ Exported extensions list${NC}"
    fi
else
    echo -e "${YELLOW}⚠️  'code' command not found. Install VSCode command line tools:${NC}"
    echo -e "   Open VSCode > Cmd+Shift+P > 'Shell Command: Install code command in PATH'"
fi

echo -e "\n${GREEN}✨ Export complete!${NC}"
echo -e "${YELLOW}💡 Review the exported files in $VSCODE_DIR${NC}"

