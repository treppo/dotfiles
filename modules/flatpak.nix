{ inputs, ... }:

{
  imports = [
    inputs.nix-flatpak.homeManagerModules.nix-flatpak
  ];

  services.flatpak = {
    enable = true;
    update.onActivation = false;
    uninstallUnmanaged = false;
    packages = [
      "org.mozilla.firefox"
      "md.obsidian.Obsidian"
      "io.podman_desktop.PodmanDesktop"
      "com.stremio.Stremio"
      "net.waterfox.waterfox"
    ];
  };
}
