{ inputs, pkgs, ... }:

{
    imports = [ inputs.luciole.homeModules.default ];

    programs.luciole = {
      enable = true;
      settings = {
        browser = {
          background_opacity = 0.5;
          view_mode = "grid";
          show_hidden = false;
        };
      };
    };
    xdg.dataFile."luciole/scripts/send-kdeconnect" = {
      executable = true;
      source = pkgs.lib.getExe (pkgs.writeShellApplication {
        name = "send-kdeconnect";
        runtimeInputs = [ pkgs.kdePackages.kdeconnect-kde ];
        text = ''
          for item in "$@"; do
            kdeconnect-cli -n "TCL 605" --share "$item"
          done
        '';
      });
    };
}
