# Development Environment Setup

This repository contains my development environment configuration files for quick setup on new machines.

## What's Included

- **Starship**: Terminal prompt configuration
- **Shell**: Zsh configuration (`.zshrc`)
- **VSCode**: Settings, keybindings, snippets, and extensions

## Quick Start

1. Clone this repository:
   ```bash
   git clone <your-repo-url> ~/Projects/adingeist-dev-setup
   cd ~/Projects/adingeist-dev-setup
   ```

2. Run the setup script:
   ```bash
   ./setup.sh
   ```

3. Install Starship (if not already installed):
   ```bash
   curl -sS https://starship.rs/install.sh | sh
   ```

4. Restart your terminal or source your shell config:
   ```bash
   source ~/.zshrc
   ```

## Directory Structure

```
.
├── starship/          # Starship prompt configuration
│   ├── starship.toml
│   └── starship-git-segment.sh
├── shell/             # Shell configuration files
│   └── .zshrc
├── vscode/            # VSCode settings
│   ├── settings.json
│   ├── keybindings.json
│   ├── snippets/
│   └── extensions.json
├── setup.sh                    # Automated setup script
├── extract-vscode-profile.sh   # Extract from VSCode profile file
├── export-vscode-settings.sh   # Export current VSCode settings
├── export-shell-config.sh      # Export current shell config
└── README.md                   # This file
```

## Initial Setup (First Time)

If you're setting this up for the first time and want to export your existing settings:

### Export Your Current Settings

**Option 1: Extract from VSCode Profile File (Recommended if you have a `.code-profile` file)**

If you have a VSCode profile export file (e.g., `Default.code-profile`):
```bash
./extract-vscode-profile.sh
```
This will extract settings, keybindings, snippets, and extensions from the profile file and place them in the `vscode/` directory.

**Option 2: Export from Current VSCode Installation**

1. **Export VSCode settings:**
   ```bash
   ./export-vscode-settings.sh
   ```
   This will copy your current VSCode settings, keybindings, snippets, and extensions list to the `vscode/` directory.

2. **Export shell configuration:**
   ```bash
   ./export-shell-config.sh
   ```
   This will copy your current `.zshrc` (and other shell configs) to the `shell/` directory.

3. **Review and commit:**
   ```bash
   git add .
   git commit -m "Initial settings export"
   ```

## Adding New Settings

### VSCode Settings

**Option 1: Use the export script (recommended)**
```bash
./export-vscode-settings.sh
```

**Option 2: Manual copy**
1. Copy your VSCode settings from:
   - Settings: `~/Library/Application Support/Code/User/settings.json`
   - Keybindings: `~/Library/Application Support/Code/User/keybindings.json`
   - Snippets: `~/Library/Application Support/Code/User/snippets/`

2. Place them in the `vscode/` directory

3. To export your installed extensions:
   ```bash
   code --list-extensions | jq -R . | jq -s . > vscode/extensions.json
   ```

### Shell Configuration

**Option 1: Use the export script (recommended)**
```bash
./export-shell-config.sh
```

**Option 2: Manual copy**
1. Copy your `.zshrc` (or `.bashrc`) to the `shell/` directory
2. The setup script will automatically symlink it

### Other Tools

You can extend the `setup.sh` script to include other tools like:
- Git configuration (`.gitconfig`)
- SSH config
- Other editor configurations (Neovim, etc.)

## How It Works

The `setup.sh` script:
1. Creates symlinks from this repository to your home directory
2. Backs up existing files before overwriting
3. Creates necessary directories if they don't exist

This means you can edit files in this repository and changes will be reflected immediately in your system.

## Syncing Across Machines

1. Make changes to files in this repository
2. Commit and push to your remote repository
3. On other machines, pull the latest changes
4. Run `./setup.sh` again (it's safe to run multiple times)

## Notes

- The script backs up existing files before creating symlinks
- Symlinks are used so changes in this repo are immediately reflected
- You can run `./setup.sh` multiple times safely

