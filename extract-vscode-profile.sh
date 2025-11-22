#!/bin/bash

# Script to extract settings, keybindings, snippets, and extensions from a VSCode profile file

set -e

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PROFILE_FILE="$SCRIPT_DIR/Default.code-profile"
VSCODE_DIR="$SCRIPT_DIR/vscode"

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${GREEN}📤 Extracting VSCode profile...${NC}\n"

if [ ! -f "$PROFILE_FILE" ]; then
    echo -e "${RED}❌ Profile file not found: $PROFILE_FILE${NC}"
    exit 1
fi

# Create vscode directory if it doesn't exist
mkdir -p "$VSCODE_DIR"
mkdir -p "$VSCODE_DIR/snippets"

# Check if jq is installed
if ! command -v jq &> /dev/null; then
    echo -e "${YELLOW}⚠️  jq is not installed. Installing via Homebrew...${NC}"
    if command -v brew &> /dev/null; then
        brew install jq
    else
        echo -e "${RED}❌ Please install jq: brew install jq${NC}"
        exit 1
    fi
fi

# Extract settings
echo -e "${GREEN}📝 Extracting settings...${NC}"
SETTINGS_JSON=$(jq -r '.settings' "$PROFILE_FILE" | jq -r '.settings' | jq .)
if [ "$SETTINGS_JSON" != "null" ] && [ -n "$SETTINGS_JSON" ]; then
    echo "$SETTINGS_JSON" | jq . > "$VSCODE_DIR/settings.json"
    echo -e "${GREEN}✅ Extracted settings.json${NC}"
else
    echo -e "${YELLOW}⚠️  No settings found in profile${NC}"
fi

# Extract keybindings
echo -e "${GREEN}⌨️  Extracting keybindings...${NC}"
KEYBINDINGS_RAW=$(jq -r '.keybindings' "$PROFILE_FILE" | jq -r '.keybindings')
if [ "$KEYBINDINGS_RAW" != "null" ] && [ -n "$KEYBINDINGS_RAW" ]; then
    # Remove comments (lines starting with //) and extract JSON array
    KEYBINDINGS_JSON=$(echo "$KEYBINDINGS_RAW" | sed '/^[[:space:]]*\/\//d' | sed 's|//.*||' | grep -o '\[.*\]' | head -1)
    if [ -n "$KEYBINDINGS_JSON" ]; then
        echo "$KEYBINDINGS_JSON" | jq . > "$VSCODE_DIR/keybindings.json" 2>/dev/null || echo "$KEYBINDINGS_JSON" > "$VSCODE_DIR/keybindings.json"
        echo -e "${GREEN}✅ Extracted keybindings.json${NC}"
    else
        # Try to write raw content (VSCode keybindings.json supports comments)
        echo "$KEYBINDINGS_RAW" > "$VSCODE_DIR/keybindings.json"
        echo -e "${GREEN}✅ Extracted keybindings.json (with comments)${NC}"
    fi
else
    echo -e "${YELLOW}⚠️  No keybindings found in profile${NC}"
fi

# Extract snippets
echo -e "${GREEN}📋 Extracting snippets...${NC}"
SNIPPETS_JSON=$(jq -r '.snippets' "$PROFILE_FILE" | jq -r '.snippets')
if [ "$SNIPPETS_JSON" != "null" ] && [ -n "$SNIPPETS_JSON" ]; then
    # Extract each language's snippets
    for lang in $(echo "$SNIPPETS_JSON" | jq -r 'keys[]'); do
        SNIPPET_CONTENT=$(echo "$SNIPPETS_JSON" | jq -r ".[\"$lang\"]")
        if [ "$SNIPPET_CONTENT" != "null" ] && [ -n "$SNIPPET_CONTENT" ]; then
            # Try to parse as JSON, if it fails, write as-is (snippets may contain comments)
            echo "$SNIPPET_CONTENT" | jq . > "$VSCODE_DIR/snippets/$lang" 2>/dev/null || echo "$SNIPPET_CONTENT" > "$VSCODE_DIR/snippets/$lang"
            echo -e "${GREEN}✅ Extracted snippets/$lang${NC}"
        fi
    done
else
    echo -e "${YELLOW}⚠️  No snippets found in profile${NC}"
fi

# Extract extensions
echo -e "${GREEN}🔌 Extracting extensions...${NC}"
EXTENSIONS_JSON=$(jq -r '.extensions' "$PROFILE_FILE")
if [ "$EXTENSIONS_JSON" != "null" ] && [ -n "$EXTENSIONS_JSON" ]; then
    # Extract extension IDs (excluding disabled ones)
    echo "$EXTENSIONS_JSON" | jq -r '.[] | select(.disabled != true) | .identifier.id' | jq -R . | jq -s . > "$VSCODE_DIR/extensions.json"
    echo -e "${GREEN}✅ Extracted extensions.json${NC}"
    echo -e "${YELLOW}💡 To install extensions, run:${NC}"
    echo -e "   cat $VSCODE_DIR/extensions.json | jq -r '.[]' | xargs -L 1 code --install-extension"
else
    echo -e "${YELLOW}⚠️  No extensions found in profile${NC}"
fi

echo -e "\n${GREEN}✨ Extraction complete!${NC}"
echo -e "${YELLOW}💡 Review the extracted files in $VSCODE_DIR${NC}"

