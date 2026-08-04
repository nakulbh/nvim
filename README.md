# nvim (LazyVim)

Personal Neovim config based on [LazyVim](https://github.com/LazyVim/LazyVim).

## Restore on a new machine

### 1. Install prerequisites

- [Neovim](https://neovim.io/) **0.11+** (0.12+ recommended later)
- `git`
- A Nerd Font (for icons) in your terminal
- For Rust: `rustup` + `rustup component add rust-analyzer`

macOS example:

```sh
brew install neovim git
```

### 2. Clone this config

Back up any existing config first, then:

```sh
# optional backup
mv ~/.config/nvim ~/.config/nvim.bak 2>/dev/null
mv ~/.local/share/nvim ~/.local/share/nvim.bak 2>/dev/null
mv ~/.local/state/nvim ~/.local/state/nvim.bak 2>/dev/null
mv ~/.cache/nvim ~/.cache/nvim.bak 2>/dev/null

git clone https://github.com/nakulbh/nvim.git ~/.config/nvim
```

### 3. First launch

```sh
nvim
```

On first open, LazyVim will install plugins from `lazy-lock.json`. Wait until it finishes, then restart Neovim once.

### 4. Optional tools

Inside Neovim:

- `:LazyExtras` — language extras (Rust is enabled in this config)
- `:Mason` — install LSPs/formatters/debuggers (e.g. `codelldb`)
- `:checkhealth` — verify setup

Rust note: this config pins `rustaceanvim` to `^8` for Neovim 0.11. `rust-analyzer` comes from **rustup**, not Mason.

### 5. Keep it updated

After changing config on one machine:

```sh
cd ~/.config/nvim
git add -A
git commit -m "Update nvim config"
git push
```

On another machine:

```sh
cd ~/.config/nvim
git pull
nvim  # then :Lazy sync if needed
```

## Layout

```
~/.config/nvim/
├── init.lua
├── lazy-lock.json      # pinned plugin versions
├── lazyvim.json        # enabled LazyVim extras
└── lua/
    ├── config/         # options, keymaps, autocmds, lazy bootstrap
    └── plugins/        # custom plugin specs (e.g. rust.lua)
```
