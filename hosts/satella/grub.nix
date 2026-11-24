{ pkgs, ... }:

{
  boot.loader.systemd-boot.enable = false;
  boot.loader = {
    efi = {
      canTouchEfiVariables = true;
    };
    grub = {
      enable = true;
      device = "nodev";
      efiSupport = true;
      extraConfig = ''
        set keymap=la
      '';
      useOSProber = true;
      gfxmodeEfi = "1920x1080,auto";

      theme = pkgs.stdenvNoCC.mkDerivation {
        pname = "crossgrub-theme";
        version = "2024";

        src = pkgs.fetchFromGitHub {
          owner = "krypciak";
          repo = "crossgrub";
          rev = "master";
          hash = "sha256-KZ03FVw7UJVmJHi7B4siYWKWWI6e1oEhb/rCDjlIdH0=";
        };

        installPhase = ''
          mkdir -p $out
          cp assets/*.png theme.txt *.pf2 $out/
        '';
      };
      configurationLimit = 15;
    };
  };
}
