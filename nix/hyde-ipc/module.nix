{ self, ... }:
let
  # Options shared by the NixOS and Home Manager modules.
  mkOptions =
    { lib, pkgs }:
    {
      enable = lib.mkEnableOption "hyde-ipc Hyprland IPC daemon";
      package = lib.mkOption {
        type = lib.types.package;
        default = self.packages.${pkgs.stdenv.hostPlatform.system}.default;
        defaultText = lib.literalExpression "hyde-ipc.packages.\${system}.default";
        description = "The package to install from.";
      };
    };

  # Builds a module; `mkConfig` decides where the package gets installed.
  mkModule =
    mkConfig:
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.hydenix.extensions.hyde-ipc;
    in
    {
      options.hydenix.extensions.hyde-ipc = mkOptions { inherit lib pkgs; };
      config = lib.mkIf cfg.enable (mkConfig cfg);
    };
in
{
  flake.modules = {
    homeManager.hyde-ipc = mkModule (cfg: {
      home.packages = [ cfg.package ];
    });

    nixos.hyde-ipc = mkModule (cfg: {
      environment.systemPackages = [ cfg.package ];
    });
  };
}
