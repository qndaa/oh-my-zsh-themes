# Oh My Zsh Themes

A collection of clean, minimal Oh My Zsh themes optimized for light backgrounds and modern terminals.

## 🎨 Themes

### Lighty

A clean, lightweight Oh My Zsh theme designed for light terminal backgrounds with JetBrains Mono font compatibility.

#### Features

- **Light background optimized** - carefully selected colors for excellent readability on light terminals
- **Git integration** - shows branch name, clean/dirty status with visual indicators
- **Exit status** - displays error codes when commands fail
- **Modern icons** - uses Nerd Font icons (optional, works without them)
- **Compact layout** - all info on one line with optional right prompt showing time
- **Username & hostname** - displays current user and machine name

#### Preview

```
👤 username @hostname 📁 ~/projects/repo  main ✓ ➜
```

With dirty git status:
```
👤 username @hostname 📁 ~/projects/repo  main ✗ ➜
```

With error status:
```
❌ 1 👤 username @hostname 📁 ~/projects/repo  main ✓ ➜
```

#### Installation

1. **Install Oh My Zsh** (if not already installed):
   ```bash
   sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
   ```

2. **Install a Nerd Font** (recommended for icons):
   - Download and install [JetBrains Mono Nerd Font](https://www.nerdfonts.com/font-downloads)
   - Or any other [Nerd Font](https://www.nerdfonts.com/)
   - Configure your terminal to use the font

3. **Install the theme**:
   ```bash
   curl -fsSL https://raw.githubusercontent.com/qndaa/oh-my-zsh-themes/main/lighty.zsh-theme \
     -o ~/.oh-my-zsh/custom/themes/lighty.zsh-theme
   ```

   Or clone this repository:
   ```bash
   git clone https://github.com/qndaa/oh-my-zsh-themes.git
   cp oh-my-zsh-themes/lighty.zsh-theme ~/.oh-my-zsh/custom/themes/
   ```

4. **Activate the theme** by editing `~/.zshrc`:
   ```bash
   ZSH_THEME="lighty"
   ```

5. **Apply changes**:
   ```bash
   source ~/.zshrc
   ```

#### Color Scheme

The theme uses colors optimized for light backgrounds:
- **Blue (#33)** - hostname
- **Teal (#37)** - directory path
- **Green (#2)** - clean git status
- **Red (#1)** - errors and dirty git status
- **Orange (#166)** - git icon when dirty
- **Dark Gray (#242)** - subtle elements (icons, time)

#### Customization

You can modify the theme by editing `~/.oh-my-zsh/custom/themes/lighty.zsh-theme`:

- **Change icons**: Modify the `ICON_*` variables
- **Adjust colors**: Edit the color codes in the colors section
- **Remove right prompt**: Comment out the `RPROMPT` line
- **Simplify prompt**: Remove components you don't need from the `PROMPT` variable

#### Requirements

- **Zsh** (5.0+)
- **Oh My Zsh**
- **Git** (for git status features)
- **Nerd Font** (optional, for icon display)

#### Compatibility

- ✅ macOS Terminal
- ✅ iTerm2
- ✅ Alacritty
- ✅ Kitty
- ✅ WezTerm
- ✅ Windows Terminal
- ✅ Most modern terminal emulators

## 📝 License

MIT License - feel free to use and modify as needed.

## 🤝 Contributing

Contributions are welcome! Feel free to:
- Submit bug reports or feature requests via Issues
- Create pull requests with improvements
- Share your own theme variations

## 📧 Contact

For questions or suggestions, please open an issue on GitHub.
