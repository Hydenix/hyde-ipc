{ inputs, ... }:
let
  build = pkgs: pkgs.callPackage ./_package.nix { inherit (inputs) src; };
in
{
  perSystem =
    { pkgs, self', ... }:
    {
      packages = {
        hyde-ipc = build pkgs;
        default = self'.packages.hyde-ipc;
      };
      checks.hyde-ipc = self'.packages.hyde-ipc;
    };

  # For consumers that want it built with their own nixpkgs.
  flake.overlays.default = final: _prev: { hyde-ipc = build final; };
}
