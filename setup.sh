#!/bin/bash

# Development Environment Setup Script
# This script sets up symlinks for your development settings on a new machine

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Get the directory where this script is located
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

echo -e "${GREEN}🚀 Setting up development environment...${NC}\n"

# Function to create symlink with backup
create_symlink() {
    local source="$1"
    local target="$2"
    local description="$3"
    
    if [ ! -f "$source" ]; then
        echo -e "${YELLOW}⚠️  Source file not found: $source${NC}"
        return
    fi
    
    # Create target directory if it doesn't exist
    mkdir -p "$(dirname "$target")"
    
    # Backup existing file if it exists and is not a symlink
    if [ -e "$target" ] && [ ! -L "$target" ]; then
        echo -e "${YELLOW}📦 Backing up existing $description...${NC}"
        mv "$target" "${target}.backup.$(date +%Y%m%d_%H%M%S)"
    fi
    
    # Remove existing symlink if it exists
    if [ -L "$target" ]; then
        rm "$target"
    fi
    
    # Create symlink
    ln -s "$source" "$target"
    echo -e "${GREEN}✅ Linked $description${NC}"
}

# Starship configuration
echo -e "\n${GREEN}📦 Setting up Starship...${NC}"
create_symlink \
    "$SCRIPT_DIR/starship/starship.toml" \
    "$HOME/.config/starship.toml" \
    "Starship config"

create_symlink \
    "$SCRIPT_DIR/starship/starship-git-segment.sh" \
    "$HOME/.config/starship-git-segment.sh" \
    "Starship git segment script"

# Shell configuration
echo -e "\n${GREEN}🐚 Setting up shell configuration...${NC}"
if [ -f "$SCRIPT_DIR/shell/.zshrc" ]; then
    create_symlink \
        "$SCRIPT_DIR/shell/.zshrc" \
        "$HOME/.zshrc" \
        "Zsh configuration"
else
    echo -e "${YELLOW}⚠️  No .zshrc found in shell/ directory${NC}"
fi

# VSCode settings
echo -e "\n${GREEN}💻 Setting up VSCode...${NC}"
VSCODE_USER_DIR="$HOME/Library/Application Support/Code/User"

if [ -d "$VSCODE_USER_DIR" ] || mkdir -p "$VSCODE_USER_DIR"; then
    if [ -f "$SCRIPT_DIR/vscode/settings.json" ]; then
        create_symlink \
            "$SCRIPT_DIR/vscode/settings.json" \
            "$VSCODE_USER_DIR/settings.json" \
            "VSCode settings"
    else
        echo -e "${YELLOW}⚠️  No settings.json found in vscode/ directory${NC}"
    fi
    
    if [ -f "$SCRIPT_DIR/vscode/keybindings.json" ]; then
        create_symlink \
            "$SCRIPT_DIR/vscode/keybindings.json" \
            "$VSCODE_USER_DIR/keybindings.json" \
            "VSCode keybindings"
    fi
    
    if [ -d "$SCRIPT_DIR/vscode/snippets" ]; then
        create_symlink \
            "$SCRIPT_DIR/vscode/snippets" \
            "$VSCODE_USER_DIR/snippets" \
            "VSCode snippets"
    fi
    
    if [ -f "$SCRIPT_DIR/vscode/extensions.json" ]; then
        echo -e "${GREEN}📋 VSCode extensions list found. Install with:${NC}"
        echo -e "   code --install-extension \$(cat $SCRIPT_DIR/vscode/extensions.json | jq -r '.[]')"
    fi
else
    echo -e "${RED}❌ Could not create VSCode directory${NC}"
fi

echo -e "\n${GREEN}✨ Setup complete!${NC}\n"
echo -e "${YELLOW}💡 Next steps:${NC}"
echo -e "   1. Restart your terminal or run: source ~/.zshrc"
echo -e "   2. Install Starship if not already installed:"
echo -e "      curl -sS https://starship.rs/install.sh | sh"
echo -e "   3. Install VSCode extensions if you have an extensions.json file"

