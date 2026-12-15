{ self, ... }:
let
  module =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.hydenix.extensions.hyde-ipc;
      allowUnfree = pkgs.config.allowUnfree or false;
    in
    {
      options.hydenix.extensions.hyde-ipc = {
        enable = lib.mkEnableOption "hyde-ipc Hyprland IPC daemon";
        package = lib.mkOption {
          type = lib.types.package;
          default = self.packages.${pkgs.stdenv.hostPlatform.system}.default;
          defaultText = lib.literalExpression "hydenix-hyde-ipc.packages.\${system}.default";
          description = "The package to install from.";
        };
      };

      config = lib.mkIf cfg.enable {
        home.packages = [ cfg.package ];
      };
    };
in
{
  flake = {
    modules.homeManager.hyde-ipc = module;
    homeModules.default = module;
  };
}
