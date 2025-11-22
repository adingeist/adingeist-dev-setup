#!/bin/bash

# Script to export your current shell configuration to this repository

set -e

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
SHELL_DIR="$SCRIPT_DIR/shell"

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}📤 Exporting shell configuration...${NC}\n"

# Create shell directory if it doesn't exist
mkdir -p "$SHELL_DIR"

# Export .zshrc
if [ -f "$HOME/.zshrc" ]; then
    cp "$HOME/.zshrc" "$SHELL_DIR/.zshrc"
    echo -e "${GREEN}✅ Exported .zshrc${NC}"
else
    echo -e "${YELLOW}⚠️  No .zshrc found${NC}"
fi

# Export .bashrc (if exists)
if [ -f "$HOME/.bashrc" ]; then
    cp "$HOME/.bashrc" "$SHELL_DIR/.bashrc"
    echo -e "${GREEN}✅ Exported .bashrc${NC}"
fi

# Export .bash_profile (if exists)
if [ -f "$HOME/.bash_profile" ]; then
    cp "$HOME/.bash_profile" "$SHELL_DIR/.bash_profile"
    echo -e "${GREEN}✅ Exported .bash_profile${NC}"
fi

echo -e "\n${GREEN}✨ Export complete!${NC}"
echo -e "${YELLOW}💡 Review the exported files in $SHELL_DIR${NC}"

