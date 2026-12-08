# Nix: NixOS + Home Manager (dendritic pattern)

One flake (`flake.nix`) built with [flake-parts](https://flake.parts/) following the
[dendritic pattern](https://github.com/mightyiam/dendritic): every `.nix` file under
`modules/` is a **flake-parts module** and is auto-imported via
[import-tree](https://github.com/vic/import-tree) — no manual imports in `flake.nix`.

## Layout

```
nix/
├── flake.nix            # inputs + import-tree ./modules
└── modules/
    ├── setup/           # infrastructure: flake-parts, systems, nixos, home-manager, flatpak
    ├── systems/<host>/  # per host: system-<host>.nix (imports lists), -boot.nix, -hardware.nix
    ├── systems/user.nix # NixOS user account (jan)
    ├── error.nix        # HM option overrides (nulls out a few defaults)
    └── <feature dirs>/  # browser, connectivity, default-apps, desktop, dev,
                         # gaming, lowLevel, mail, media
```

`setup/nixos.nix` and `setup/home-manager.nix` define the options
`configurations.nixos.<name>` and `configurations.home-manager.<name>`
and turn them into `nixosConfigurations` / `homeConfigurations`.

Hosts / configuration names:

| Host        | NixOS          | Home Manager   |
|-------------|----------------|----------------|
| desktop     | `nixDesktop`   | `nixDesktop`   |
| laptop      | `pfadiLaptop`  | `pfadiLaptop`  |
| salsapad    | `salsaPad`     | `salsaPad`     |

## Build

```bash
# from the repo root
sudo nixos-rebuild switch --flake ./nix#<name>
home-manager switch --flake ./nix#<name>
```

Use `./nix`, not `nix` — a bare `nix#…` is resolved as a flake *registry* name.

Fish aliases (`fish/config.fish`) — config name = `hostname`:

| Alias    | Runs                                                    |
|----------|---------------------------------------------------------|
| `hmb`    | `home-manager switch --flake ~/configuration/nix/#(hostname)` |
| `nixb`   | `sudo nixos-rebuild switch --flake ~/configuration/nix/` |
| `nixboot`| `sudo nixos-rebuild boot --flake ~/configuration/nix/`   |
| `nixu`   | `nix flake update --flake ~/configuration/nix/`          |
Flakes only see git-tracked files: `git add` new files before building.
`nix/result` is a build symlink, ignored by git.

## Adding a feature

1. Create a file anywhere under `modules/` that defines a NixOS and/or Home Manager module:

   ```nix
   { ... }:
   {
     flake.modules.nixos.myfeature = { pkgs, ... }: {
       # NixOS config
     };

     flake.modules.homeManager.myfeature = { config, pkgs, ... }: {
       # Home Manager config
     };
   }
   ```

2. Enable it per host by adding `myfeature` to the `imports` list in
   `modules/systems/<host>/system-<host>.nix`
   (`with config.flake.modules.nixos; [ … ]` / `with config.flake.modules.homeManager; [ … ]`).
   Auto-import only makes the module *available* — hosts opt in explicitly.

## Adding a host

Create `modules/systems/<host>/` with `system-<host>.nix`, `<host>-boot.nix` and
`<host>-hardware.nix` (copy an existing host), then set
`configurations.nixos.<name>.module` and `configurations.home-manager.<name>.module`
with the desired imports and `networking.hostName`.
