{
  description = "Cross-platform Home Manager configuration for macOS and Fedora Linux";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-flatpak.url = "github:gmodena/nix-flatpak";
  };

  outputs =
    {
      nixpkgs,
      home-manager,
      nix-flatpak,
      ...
    }@inputs:
    let
      overlay = import ./pkgs;
      mkPkgs =
        system:
        import nixpkgs {
          inherit system;
          config.allowUnfree = true;
          overlays = [ overlay ];
        };
      customPackages =
        system:
        let
          pkgs = mkPkgs system;
        in
        {
          inherit (pkgs)
            agy
            pi
            omnidiff
            weave
            paclear
            ;
        };
    in
    {
      packages = {
        aarch64-darwin = customPackages "aarch64-darwin";
        x86_64-linux = customPackages "x86_64-linux";
      };

      homeConfigurations = {
        "treppo@macos" = home-manager.lib.homeManagerConfiguration {
          pkgs = mkPkgs "aarch64-darwin";
          extraSpecialArgs = { inherit inputs; };
          modules = [ ./hosts/darwin.nix ];
        };

        "treppo@linux" = home-manager.lib.homeManagerConfiguration {
          pkgs = mkPkgs "x86_64-linux";
          extraSpecialArgs = { inherit inputs; };
          modules = [ ./hosts/linux.nix ];
        };
      };
    };
}
