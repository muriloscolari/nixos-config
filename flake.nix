{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    helium-flake.url = "github:oxcl/nix-flake-helium-browser";
    helium-flake.inputs.nixpkgs.follows = "nixpkgs";
    sonora.url = "github:sonorahq/sonora/stable";
    nixos-conf-editor.url = "github:snowfallorg/nixos-conf-editor";
    elegant-grub2-themes = {
      url = "github:vinceliuice/Elegant-grub2-themes";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      nixpkgs,
      helium-flake,
      sonora,
      nixos-conf-editor,
      elegant-grub2-themes,
      ...
    }:
    {
      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./configuration.nix
          helium-flake.nixosModules.default
          sonora.nixosModules.default
          elegant-grub2-themes.nixosModules.default
          ({ pkgs, ... }: {
            nix.settings = {
              extra-substituters = [ "https://sonora.cachix.org" ];
              extra-trusted-public-keys = [
                "sonora.cachix.org-1:qbPeDsvZPbwUWHpQS5Oe0bjz5oHAVscHem+MCzwrc9Q="
              ];
            };

            environment.systemPackages = [
              nixos-conf-editor.packages.${pkgs.stdenv.hostPlatform.system}.nixos-conf-editor
            ];

            programs.helium = {
              enable = true;

              flags = [
                "--enable-features=HeliumMiddleClickAutoscroll,WaylandExternalBeginFrameSource"
              ];

              policies = {
                ExtensionInstallForcelist = [
                  "nngceckbapebfimnlniiiahkandclblb" # Bitwarden
                  "mnjggcdmjocbbbhaepdhchncahnbgone" # SponsorBlock
                  "gebbhagfogifgggkldgodflihgfeippi" # Return YouTube Dislike
                  "dlnejlppicbjfcfcedcflplfjajinajd" # Bonjourr
                  "mgngbgbhliflggkamjnpdmegbkidiapm" # Remove YouTube Shorts
                  "ndpmhjnlfkgfalaieeneneenijondgag" # YouTube Anti Translate
                ];
              };
            };

            programs.sonora = {
              enable = true;
              settings = {
                general.provider = "youtube";
                playback.gapless = true;
                appearance.theme = "dark";
              };
            };
          })
        ];
      };
    };
}
