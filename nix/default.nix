{ self, inputs, ... }:
{
  flake = {
    # `homeModules.default` brings in the module; it is still off until enabled.
    homeModules = {
      default = self.modules.homeManager.hyde-ipc;
      hyde-ipc = self.modules.homeManager.hyde-ipc;
    };

    # Use it as `package = pkgs.hyde-ipc` once the overlay is applied.
    overlays.default = final: _prev: {
      hyde-ipc = final.callPackage ./hyde-ipc/_package.nix { src = inputs.src-hyde-ipc; };
    };
  };
}