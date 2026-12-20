{
  description = "Home Manager configuration of shiphan";

  inputs = {
    # Specify the source of Home Manager and Nixpkgs.
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-26.05";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nvim-dependencies = {
      url = "/home/shiphan/.config/nvim"; # TODO: this is now been recognized as a "path" not a git repo
      # url = "github:shiphan/nvim-config";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    kde-svg-cursor2hyprcursor = {
      url = "github:Shiphan/kde-svg-cursor2hyprcursor";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      nvim-dependencies,
      kde-svg-cursor2hyprcursor,
      nixpkgs-stable,
      ...
    }@args:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      pkgs-stable = nixpkgs-stable.legacyPackages.${system};
      self-pkgs = self.packages.${system};
      kde-svg-cursor2hyprcursor-pkgs = kde-svg-cursor2hyprcursor.packages.${system};
    in
    {
      homeConfigurations."shiphan" = home-manager.lib.homeManagerConfiguration {
        inherit pkgs;

        # Specify your home configuration modules here, for example,
        # the path to your home.nix.
        modules = [
          ./home.nix
          ./modules/theme.nix
          ./modules/shell.nix
          ./modules/desktop-environment.nix
          ./modules/git.nix
          ./modules/xdg-config-home.nix
          # ./modules/qemu-windows-vm.nix
          # ./modules/qemu-arch-vm.nix
          nvim-dependencies.home-manager-module
        ];

        # Optionally use extraSpecialArgs
        # to pass through arguments to home.nix
        extraSpecialArgs = args // {
          inherit self-pkgs pkgs-stable kde-svg-cursor2hyprcursor-pkgs;
        };
      };
      packages.${system} =
        let
          inherit (pkgs) callPackage;
        in
        {
          fcitx5-mcbopomofo = callPackage ./pkgs/fcitx5-mcbopomofo.nix { };
          fontc = callPackage ./pkgs/fontc.nix { };
          googlesans-code = callPackage ./pkgs/googlesans-code.nix { fontc = self.packages.${system}.fontc; };
          snackdaemon = callPackage ./pkgs/snackdaemon.nix { };
          wdi = callPackage ./pkgs/wdi.nix { };
        };
      formatter.${system} = pkgs.nixfmt-tree;
    };
}
