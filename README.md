# hydenix-hyde-ipc

An optional [hydenix](https://github.com/ClementBobin/hydenix) extension for
[HyDE-Project/hyde-ipc](https://github.com/HyDE-Project/hyde-ipc): hyde-ipc Hyprland IPC daemon.

The upstream source is not copied here. It is downloaded at the revision pinned in
`.tack/pins.lock.json` and packaged by Nix. Upstream's own license applies to it.

Builds the `hyde-ipc` CLI with the nixpkgs Rust toolchain.

## Use

Nothing is enabled by default. Add the module to your Home Manager config and switch it on:

```nix
# flake.nix (tack: add `hydenix-hyde-ipc` to your .tack/pins.toml)
inputs.hydenix-hyde-ipc.url = "github:ClementBobin/hydenix-hyde-ipc";

# home-manager
imports = [ inputs.hydenix-hyde-ipc.homeModules.default ];
hydenix.extensions.hyde-ipc.enable = true;
```

The package is also available as `packages.<system>.default` and `overlays.default`.

## Develop

```sh
nix build            # build into ./result
nix develop          # dev shell (or `direnv allow`)
tack update src      # move to upstream's newest commit, then commit the lock
```
