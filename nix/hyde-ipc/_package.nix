{
  lib,
  rustPlatform,
  src,
}:
rustPlatform.buildRustPackage {
  pname = "hyde-ipc";
  version = (lib.importTOML "${src}/Cargo.toml").workspace.package.version;

  inherit src;

  cargoLock.lockFile = "${src}/Cargo.lock";
  cargoBuildFlags = [
    "--package"
    "hyde-ipc"
  ];
  doCheck = false;

  meta = {
    description = "Hyprland IPC client for HyDE";
    homepage = "https://github.com/HyDE-Project/hyde-ipc";
    license = lib.licenses.mit;
    mainProgram = "hyde-ipc";
    platforms = lib.platforms.linux;
  };
}
