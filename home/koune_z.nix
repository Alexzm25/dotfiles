{ config, pkgs, ... }:

{
  home.username = "koune_z";
  home.homeDirectory = "/home/koune_z";

  home.packages = with pkgs; [
    chromium
    claude-code
  ];

  programs.git = {
    enable = true;
      settings.user = {
        name = "Alexzm25";
        email = "alex.zuniga.monge@est.una.ac.cr" ;
    };
  };

  programs.bash.enable = true;

  programs.home-manager.enable = true;

  # No cambiar: versión con la que se empezó a usar Home Manager.
  home.stateVersion = "26.11";
}
