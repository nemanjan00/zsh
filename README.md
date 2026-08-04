# zsh config

Modular zsh configuration. Machine-agnostic by design: everything here is safe to
be public and makes sense on any PC. Machine-specific things (PATH, toolchains,
secrets, GUI/session setup) belong in `~/.zshrc`, which sources this repo.

## Install

### Manual

```sh
git clone https://github.com/nemanjan00/zsh.git ~/.zsh
echo 'source ~/.zsh/index.zsh' >> ~/.zshrc
zsh
```

That is all. On first launch the config bootstraps itself:

1. [antidote](https://github.com/mattmc3/antidote) (the plugin manager) is
   cloned to `~/.antidote` if missing.
2. All plugins from `plugins.txt` are cloned and compiled into a static load
   file at `~/.zsh_plugins.zsh`.

The first start needs network access and takes a few seconds; every start after
that just sources the static file.

To make zsh the default shell:

```sh
chsh -s /usr/bin/zsh
```

### Ansible

`deploy.yml` does the full setup on remote hosts: installs zsh, sets it as the
default shell, clones this repo and antidote, and adds the `source` line to
`~/.zshrc`.

```sh
ansible-playbook -i <inventory> ~/.zsh/deploy.yml
```

### Requirements

- `zsh`, `git` — hard requirements
- A [Nerd Font](https://www.nerdfonts.com/) — the prompt uses nerdfont glyphs
- Optional, used by aliases if installed: `exa`, `ripgrep`, `fzf`, `neovim`,
  `pygmentize`, `mpv`, `timewarrior` (prompt segment)

## Structure

| File | Purpose |
| --- | --- |
| `index.zsh` | Entry point, sources everything else |
| `antidote.zsh` | Bootstraps antidote and loads `plugins.txt` |
| `plugins.txt` | Plugin list (antidote bundle file) |
| `aliases.zsh` | Aliases |
| `functions.zsh` | Shell functions |
| `settings.zsh` | Shell options, env vars, keybindings |
| `segments.zsh` | Powerlevel10k prompt segments |
| `title.zsh` | Terminal title hooks |
| `deploy.yml` | Ansible playbook for remote installs |

## Plugins

Managed by antidote. The list lives in `plugins.txt`:

- oh-my-zsh libs: history, completion, key-bindings
- oh-my-zsh vi-mode
- [zsh-autoenv](https://github.com/Tarrasch/zsh-autoenv) — auto-source `.autoenv.zsh` per directory
- [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions) — inline history suggestions
- [powerlevel10k](https://github.com/romkatv/powerlevel10k) — prompt theme
- [zsh-autopair](https://github.com/hlissner/zsh-autopair) — auto-close brackets and quotes
- [zsh-colored-man-pages](https://github.com/ael-code/zsh-colored-man-pages)
- [zsh-command-time](https://github.com/popstas/zsh-command-time) — execution time of long commands
- [zsh-z](https://github.com/agkozak/zsh-z) — jump to frequently used directories

To add or remove a plugin, edit `plugins.txt` and open a new shell — the static
file regenerates automatically whenever `plugins.txt` is newer.

To update installed plugins:

```sh
source ~/.antidote/antidote.zsh
antidote update
```
