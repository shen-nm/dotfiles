# dotfiles

My Linux desktop: [Niri](https://github.com/niri-wm/niri) (a scrollable-tiling Wayland compositor) with the [Noctalia](https://github.com/noctalia-dev/noctalia) shell, and a terminal workflow built around kitty, yazi and Neovim. One colour palette, generated from the wallpaper, themes all of it.

<img width="100%" alt="Desktop" src="https://github.com/user-attachments/assets/24511c21-23fd-47c0-b82b-3c432f55a5f1" />
<img width="100%" alt="Terminal" src="https://github.com/user-attachments/assets/258efbe9-92fa-44aa-a699-c61b48740d8e" />
<img width="100%" alt="Overview" src="https://github.com/user-attachments/assets/b6b36a35-75b9-43e3-85a5-8cb53d8e5b19" />

## What's inside

| Package | What it is | Ends up in |
|---|---|---|
| `niri` | Compositor config, split into one file per concern and pulled together by `config.kdl` | `~/.config/niri` |
| `noctalia` | Shell config: bar, dock, lockscreen, idle behaviour | `~/.config/noctalia` |
| `kitty` | Terminal | `~/.config/kitty` |
| `yazi` | File manager, with `sshfs` and `compress` plugins | `~/.config/yazi` |
| `nvim` | Neovim, based on [kickstart.nvim](https://github.com/nvim-lua/kickstart.nvim) | `~/.config/nvim` |
| `bash` | `.bashrc`: environment, aliases, prompt | `~/.bashrc` |
| `oh-my-posh` | Prompt theme | `~/.config/oh-my-posh` |
| `fastfetch` | System info shown in new terminals | `~/.config/fastfetch` |
| `desktop` | Default apps and a "Neovim (Kitty)" launcher entry | `~/.config`, `~/.local/share/applications` |
| `bin` | Helper scripts (see [Scripts](#scripts)) | `~/.local/bin` |
| `wallpapers` | Wallpapers | `~/Wallpapers` |
| `etc` | [logiops](https://github.com/PixlOne/logiops) config for a Logitech MX Master 3S | `/etc/logid.cfg` |

## One palette for everything

The colours come from the current wallpaper (a Material You palette, via Noctalia and [matugen](https://github.com/InioX/matugen)) and are written into each app's theme file:

| App | Generated file |
|---|---|
| niri (borders, focus ring) | `niri/niri/noctalia.kdl` |
| kitty | `kitty/kitty/themes/noctalia.conf` |
| yazi | `yazi/yazi/flavors/noctalia.yazi` |
| Neovim | `nvim/.config/nvim/lua/palette.lua` |

Change the wallpaper and everything follows, so avoid hand-editing those files. Running Neovim instances recolour live: the config reloads the palette when it receives `SIGUSR1` (`pkill -USR1 -x nvim`).

## Requirements

<details>
<summary>Packages used by these configs</summary>

**Core**
- `niri`, `noctalia`, `xwayland-satellite`, `matugen`
- `kitty` with [JetBrainsMono Nerd Font](https://www.nerdfonts.com/)
- `yazi`, `oh-my-posh`, `fastfetch`, `eza`, `fzf`
- [`stow`](https://www.gnu.org/software/stow/) to link the files

**Used by keybinds and startup**
- `wireplumber` (`wpctl`), `playerctl`, `brightnessctl`, `ddcutil`
- `udiskie`, `easyeffects`, `gnome-keyring`, `xdg-desktop-portal-gnome` (screen sharing)

**Used by yazi's openers**
- `imv`, `mpv`, `zathura`, `ouch`, `7z`

**Neovim**
- Neovim 0.12 or newer (uses the built-in `vim.pack`)
- `git`, `make`, a C compiler, `ripgrep`, `fd`, the `tree-sitter` CLI

**Optional**
- `lazygit`, `logiops`, `spotdl`, `ffmpeg`, `rsync`, `efibootmgr`
- Apps bound to keys: Vivaldi, Obsidian, Nautilus

</details>

## Install

Every top-level folder is a [GNU Stow](https://www.gnu.org/software/stow/) package that mirrors where its files should go.

```bash
git clone https://github.com/shen-nm/dotfiles ~/dotfiles
cd ~/dotfiles

# Stow refuses to overwrite real files, so move existing configs aside first
mv ~/.bashrc ~/.bashrc.bak
mv ~/.config/nvim ~/.config/nvim.bak    # repeat for any other config you already have

# Packages that mirror $HOME
stow -t ~ bash bin desktop fastfetch noctalia nvim oh-my-posh wallpapers

# Packages that mirror ~/.config
stow -t ~/.config kitty niri yazi

# System file: copy instead of linking
sudo cp etc/logid.cfg /etc/logid.cfg
sudo systemctl restart logid
```

Open a new shell, then start niri from a TTY or your display manager. The first Neovim launch installs its plugins, so it needs a network connection.

Stow links whole directories, so `~/.config/nvim` and the others point straight into this repo. Anything an app writes there ends up in `git status`: Neovim's `nvim-pack-lock.json`, or Noctalia's `config.toml` when you change a setting in its UI.

### Change before using

These are specific to my machines:

- **`niri/niri/outputs.kdl`**: monitor names and modes. Find yours with `niri msg outputs`.
- **`niri/niri/inputs.kdl`**: keyboard layouts are `us` and `ee`, toggled with `Super+Space`.
- **`noctalia/.config/noctalia/config.toml`**: calendar account, battery device and per-monitor widgets.
- **`bash/.bashrc`**: NixOS aliases (flake in `/etc/nixos`), a few Arch leftovers, `BROWSER`, and personal aliases. Delete what doesn't apply.
- **`bin/.local/bin/sync-music.sh`**: the home server address, and the matching `music-pull` / `music-push` aliases in `.bashrc`.
- **`etc/logid.cfg`**: the device name. Run `sudo logid` to see yours.
- **`kitty.conf`** includes `~/.config/kitty/custom.conf` for machine-specific overrides. That file isn't tracked.

## Keybindings

`Mod` is the Super key. The full list lives in `niri/niri/binds.kdl`, and `Mod+Shift+/` shows an overlay in niri.

<details>
<summary>Most-used binds</summary>

| Keys | Action |
|---|---|
| `Mod+Return` | Terminal (kitty) |
| `Mod+Shift+Return` | App launcher |
| `Mod+E` | File manager (yazi); `Mod+Ctrl+E` for Nautilus |
| `Mod+B` / `Mod+N` | Browser / Obsidian |
| `Mod+V` | Clipboard history |
| `Mod+T` | Toggle scratchpad terminal |
| `Mod+W` | Overview |
| `Mod+Q` | Close window |
| `Mod+F` / `Mod+Shift+F` | Maximise column / fullscreen |
| `Mod+Shift+V` | Toggle floating |
| `Mod+←↓↑→` | Move focus |
| `Mod+Ctrl+←↓↑→` | Move window or column |
| `Mod+Shift+←↓↑→` | Send column to another monitor |
| `Mod+,` / `Mod+.` | Pull window into a column / push it out |
| `Mod+R` | Cycle column width presets |
| `Mod+-` / `Mod+=` | Shrink / grow column by 10% |
| `Mod+1`–`9` | Go to workspace (`Shift` to move the column there) |
| `Mod+U` / `Mod+I` | Workspace up / down |
| `Mod+Shift+S` | Screenshot a region |
| `Print` | Screenshot UI |
| `Mod+M` | Mute microphone |
| `Mod+Shift+L` | Lock |
| `Mod+Shift+Q` | Session menu |
| `Mod+Shift+E` | Quit niri |

</details>

The mouse's gesture button is mapped in `etc/logid.cfg` to the same workspace and column shortcuts.

## Neovim

A single-file `init.lua` based on kickstart.nvim, using Neovim's built-in plugin manager. Plugin versions are pinned in `nvim-pack-lock.json`; update them with `:lua vim.pack.update()`.

Included: LSP (Mason, with `lua_ls`), completion (blink.cmp), Telescope, Treesitter, formatting (conform), neo-tree, gitsigns, which-key, todo-comments and mini.nvim. Colours come from the generated palette, with Telescope highlights on top.

The leader key is Space. A few keymaps:

| Keys | Action |
|---|---|
| `<leader>w` / `<leader>q` | Save / quit |
| `<leader>e` | Toggle file explorer |
| `<leader>sf` | Search files |
| `<leader>sg` | Search by grep |
| `<leader>/` | Fuzzy search in the current buffer |

## Scripts

All in `bin/.local/bin`:

| Script | What it does |
|---|---|
| `boot-windows.sh` | Sets the next boot to entry `0000` with `efibootmgr` and reboots. Assumes Windows is `Boot0000`; check with `efibootmgr`. |
| `get-music.sh` | `get-music <spotify-url>` downloads a track or playlist into `~/Music/Library/{artist}/{album}` with synced lyrics, using `spotdl`. Expects cookies in `~/spotify-cookies.txt`. |
| `flac2mp3.sh` | Converts every FLAC in `~/Music/Library` to 320k MP3 in parallel, keeping tags and cover art. **It deletes the original FLACs afterwards**, along with any `.lrc` and `.txt` files. |
| `sync-music.sh` | Mirrors `~/Music/Library` to my home server with `rsync --delete`, so files missing locally are removed from the server. |

The `upload-music` alias in `.bashrc` chains the last two.

## Repo layout

```
.
├── bash/.bashrc
├── bin/.local/bin/              # scripts
├── desktop/                     # mimeapps.list, nvim-kitty.desktop
├── etc/logid.cfg
├── fastfetch/.config/fastfetch/
├── kitty/kitty/                 # themes/noctalia.conf is generated
├── niri/niri/                   # config.kdl + one .kdl per concern
├── noctalia/.config/noctalia/
├── nvim/.config/nvim/
├── oh-my-posh/.config/oh-my-posh/
├── wallpapers/Wallpapers/
└── yazi/yazi/                   # keymap, openers, plugins, noctalia flavor
```

Folders such as `kitty/kitty` are stowed into `~/.config`; folders such as `nvim/.config/nvim` are stowed into `~`.

## License

[MIT](LICENSE)
