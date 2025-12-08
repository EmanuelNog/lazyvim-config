# AGENTS.md - Neovim LazyVim Configuration

## Commands
- **Format**: `stylua .` (formats all Lua files)
- **Lint**: No dedicated linter configured
- **Test**: `:checkhealth` in Neovim (verifies config health)
- **Single test**: N/A (no unit tests in config)

## Code Style
- **Language**: Lua 5.1+ (Neovim runtime)
- **Indentation**: 2 spaces
- **Line width**: 120 characters
- **Naming**: snake_case for functions/variables, PascalCase for modules
- **Imports**: `require("module.path")` at top of files
- **Error handling**: Use `pcall()` for protected calls, `error()` for failures
- **Types**: Dynamic typing, no explicit type annotations
- **Plugins**: Return table from plugin files, use `opts` function for configuration
- **Comments**: Single-line `--` comments, avoid unless necessary

## Structure
- `lua/config/`: Core configuration files
- `lua/plugins/`: Plugin definitions (return tables with plugin specs)
- Follow LazyVim conventions for plugin configuration

## Defaults Location
- **Keymaps**: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
- **Options**: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
- **Autocmds**: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
- **Plugins**: https://github.com/LazyVim/LazyVim/tree/main/lua/lazyvim/plugins</content>
<parameter name="filePath">/root/.config/nvim/AGENTS.md