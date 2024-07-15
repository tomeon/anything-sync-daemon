# Anything-sync-daemon

Anything-sync-daemon (asd) is a tiny pseudo-daemon designed to manage user
defined dirs in tmpfs and to periodically sync back to the physical disc
(HDD/SSD). This is accomplished via a bind-mounting step and an innovative use
of rsync to maintain back-up and synchronization between the two. One of the
major design goals of asd is a completely transparent user experience.

## Documentation

Consult the `asd(1)` man page (available [here](/USAGE.md)) or
[the Arch Linux `asd` wiki page](https://wiki.archlinux.org/index.php/Anything-sync-daemon).

## Installation from Source

To build from source, see [the included INSTALL](/INSTALL) text document.

## Installation from Distro Packages

- ![logo](http://www.monitorix.org/imgs/archlinux.png "arch logo")Arch: in the [AUR](https://aur.archlinux.org/packages/anything-sync-daemon).

## Installation with the [Nix package manager](https://nixos.org)

Anything-sync-daemon includes a [Nix flake](https://nix.dev/manual/nix/latest/command-ref/new-cli/nix3-flake.html)
that provides the `anything-sync-daemon` package,
`services.anything-sync-daemon` NixOS module](#nixos-module), and [the
`services.anything-sync-daemon` Home Manager module](#home-manager-module).

### NixOS Module

Add `github:graysky2/anything-sync-daemon#nixosModules.anything-sync-daemon` to
your NixOS configuration:

```nix
{
  inputs = {
    anything-sync-daemon.url = "github:graysky2/anything-sync-daemon";
    nixpkgs.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";
  };

  outputs = {
    anything-sync-daemon,
    nixpkgs,
    ...
  }: {
    nixosConfigurations.my-system = inputs.nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        anything-sync-daemon.nixosModules.anything-sync-daemon
        # etc.
      ];
    };
  };
}
```

Please see [the NixOS module documentation](/doc/nixos-modules.md) for
available options and their usage.

### Home Manager Module

Add `github:graysky2/anything-sync-daemon#homeModules.anything-sync-daemon` to
your Home Manager configuration:

```nix
{
  inputs = {
    anything-sync-daemon.url = "github:graysky2/anything-sync-daemon";
    home-manager.url = "github:nix-community/home-manager";
    nixpkgs.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";
  };

  outputs = {
    anything-sync-daemon,
    home-manager,
    nixpkgs,
    ...
  }: {
    homeConfigurations.my-user = inputs.home-manager.lib.homeManagerConfiguration {
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
      system = "x86_64-linux";
      modules = [
        anything-sync-daemon.homeModules.anything-sync-daemon
        # etc.
      ];
    };
  };
}
```

Please see [the Home Manager module documentation](/doc/home-modules.md) for
available options and their usage.
