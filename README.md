# Niko's NixOS Configuration

## Structure

```
├── flake.nix              # Main flake configuration
├── lib/
│   └── default.nix        # mkSystem & mkHome helpers
│
├── hosts/
│   ├── common/
│   │   ├── global/        # Mandatory for all hosts
│   │   │   ├── locale.nix
│   │   │   ├── nix.nix
│   │   │   ├── security.nix
│   │   │   ├── theme.nix
│   │   │   └── user.nix
│   │   └── optional/      # Feature flags (imported per-host)
│   │       ├── docker.nix
│   │       ├── niri.nix
│   │       ├── umbriel.nix
│   │       └── filemanager.nix
│   ├── gom/               # ThinkPad T14s (desktop + dev)
│   ├── boldan/            # Server
│   └── barlow/            # Laptop
│
├── homes/niko/
│   ├── global/            # Mandatory for all hosts
│   │   ├── home.nix
│   │   ├── shell.nix
│   │   └── shell/         # Fish config & tools
│   ├── optional/          # Feature flags (imported per-host)
│   │   ├── desktop.nix    # Niri/Umbriel, Noctalia, Vicinae, etc
│   │   ├── dev.nix        # Work tools
│   │   └── desktop/
│   ├── gom.nix            # Host-specific imports
│   ├── boldan.nix
│   └── barlow.nix
│
├── pkgs/
│   └── catppuccin.nix     # Catppuccin theme configuration (imported by hosts/homes)
│
├── overlays/              # Package/module overrides (for future use)
│   └── README.md
│
└── modules/               # Custom NixOS/HM modules (for future use)
    ├── nixos/
    ├── home-manager/
    └── README.md
```

## Usage

### Build & Switch NixOS system
```bash
nh os switch .

nh os switch . --hostname gom
```

### Build & Switch Home Manager
```bash
nh home switch .
```

### View available configs
```bash
nix flake show
```

## Architecture

### Global vs Optional
- **Global**: Configuration applied to all systems (mandatory)
  - Core system services (nix, security, locale)
  - User setup and shell
  
- **Optional**: Feature flags enabled per host
  - Desktop environments (Niri, Umbriel)
  - Development tools
  - Optional services (docker, printing)

### Per-Host Customization
Each host:
1. Imports `../common/global/` (mandatory)
2. Imports specific features from `../common/optional/`
3. Adds host-specific configuration

Example `hosts/gom/default.nix`:
```nix
imports = [
  ../common/global
  ../common/optional/niri.nix
  ../common/optional/umbriel.nix
  ../common/optional/docker.nix
];
```

### Wayland sessions
Niri and Umbriel are both installed and configured, so either can be selected at login.
The Umbriel NixOS and Home Manager modules come from `inputs.umbriel`. Its NixOS module
installs the upstream package, which is fetched from `umbriel.cachix.org`; the Home
Manager module reuses that package instead of installing a second copy. To use only one
compositor, remove the other's import from the host and its config from
`homes/niko/optional/desktop.nix`.

## Home Manager

Home Manager uses the same pattern:
- `homes/niko/global/` - Baseline (git, fish, keyring)
- `homes/niko/optional/` - Features (desktop, dev tools)
- `homes/niko/{hostname}.nix` - Host-specific imports

Example `homes/niko/gom.nix`:
```nix
imports = [
  ./optional/desktop.nix
  ./optional/dev.nix
];
```

## Adding a New Host

1. Create `hosts/newhost/default.nix`:
```nix
{ ... }:
{
  imports = [
    ../common/global
    ../common/optional/feature.nix
  ];
  networking.hostName = "newhost";
  # Add host-specific config
}
```

2. Create `hosts/newhost/hardware-configuration.nix` (from `nixos-generate-config`)

3. Create `homes/niko/newhost.nix`:
```nix
{ ... }:
{
  imports = [ ./optional/desktop.nix ];
}
```

4. Register in `flake.nix`:
```nix
newhost = mkSystem "newhost" { };
"niko@newhost" = mkHome { hostname = "newhost"; };
```
