# configuration

My NixOS + Home Manager setup and dotfiles, published as a portfolio piece.

> [!IMPORTANT]
> **Disclaimer:** This is a sanitized public snapshot. It is **not** the configuration I actually run.
> Secrets, personal accounts (mail, calendar, smart home), private URLs and other personal details
> have been removed or replaced with placeholders, so some features are incomplete and the
> configuration may not build or behave exactly as shown. It's here to show structure and approach,
> not to be deployed as is.

## Highlights

- **Nix flake** (NixOS + Home Manager) built with [flake-parts](https://flake.parts/) in the
  [dendritic pattern](https://github.com/mightyiam/dendritic). Every module is auto-imported,
  and hosts are just lists of feature modules. See [`nix/README.md`](nix/README.md).
- **Multi-host**: one desktop and two laptops sharing the same feature modules.
- **Unified theming with [matugen](https://github.com/InioX/matugen)**: a single palette file in
  `themes/` generates matching themes for Hyprland, kitty, tmux, Neovim, GTK/Qt, Zen browser,
  Obsidian, opencode and more on every rebuild.
- **Desktop**: Hyprland (Lua config) with the noctalia shell.
- **Terminal workflow**: fish, tmux, kitty, Neovim, yazi, xplr and superfile.
- **Dev templates**: `templates/` holds flake + direnv templates (Python scientific, STM32 C, Typst, …).

## Layout

| Directory | Contents |
|-----------|----------|
| `nix/` | Flake, NixOS and Home Manager modules, per-host configs |
| `hypr/`, `noctalia/` | Window manager and shell |
| `nvim/`, `tmux/`, `fish/`, `kitty/` | Editor and terminal |
| `themes/` | matugen palettes |
| `templates/`, `scripts/` | Project templates and helper scripts |
| everything else | Per-tool config, deployed by Home Manager |

## License

Third-party content (for example the skills in `agents/skills/` and the bundled fonts) keeps its
original license. See the license files next to it.
