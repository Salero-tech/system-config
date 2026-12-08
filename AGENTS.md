# AGENTS.md

Personal dotfiles/config repository.

## Structure
Most directories hold config for one tool (e.g. `nvim/`, `fish/`, `tmux/`, `hypr/`, `kitty/`).

## Guidelines
- Keep changes minimal and scoped to the relevant tool's directory.
- Match the existing style/format of the file being edited.
- No tests. Configs are deployed by Home Manager (see `nix/`).

## Matugen theming
Matugen generates app themes from a palette file in `themes/` (active: `nord-deep.json` — a darker Nord, derived from `nord.json` with only the surface/background slots changed). `nix/modules/desktop/matugen.nix` defines `theme.templates` and regenerates all outputs on every `home-manager switch`.

Adding theming for a tool:
1. Create template `<tool>/<tool>-theme-matugen.<ext>` using matugen syntax: `{{colors.<slot>.default.hex}}` (filters: `set_lightness: N` sets absolute HSL lightness, `lighten: N` shifts it).
2. Register it in the tool's Home Manager module: `theme.templates.<name> = { input; outputDir; outputName; postHook (optional); }`. List existing ones with `grep -rn 'theme\.templates\.' nix/modules`.
3. `git add` new files, then rebuild Home Manager (see `nix/README.md`).
4. Point the tool at the generated file.

opencode: set `"theme": "opencode-matugen"` in `opencode/tui.json` (deployed read-only to `~/.config/opencode/tui.json`, so interactive `/theme` switches can't persist, by design). Not `opencode.json`, which rejects unknown keys.

Readability rule (dark themes): never use `*_container` / `on_*_fixed_variant` / `surface_variant` slots for **text** — they are dark background-surface colors. Use `primary`/`secondary`/`tertiary`/`error`/`*_fixed_dim`, and `outline | set_lightness: 55.0` for "bright black"/comments.

## `nix/`
Nix flake (NixOS + Home Manager, dendritic pattern with flake-parts). Layout, adding features/hosts, build commands and the fish aliases (`hmb`, `nixb`, `nixboot`, `nixu`) are documented **only** in `nix/README.md` — read it before touching `nix/`, and update it there instead of duplicating here.
