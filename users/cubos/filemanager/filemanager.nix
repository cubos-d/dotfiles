{ inputs, ... }:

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
}
