{ config, pkgs, ... }:

{
  home.username = "koune_z";
  home.homeDirectory = "/home/koune_z";

  home.packages = with pkgs; [
    chromium
    claude-code
    btop
    nerd-fonts.jetbrains-mono
  ];

  # Hace visibles para el sistema las fuentes instaladas en home.packages
  fonts.fontconfig.enable = true;

  programs.git = {
    enable = true;
      settings.user = {
        name = "Alexzm25";
        email = "alex.zuniga.monge@est.una.ac.cr" ;
    };
  };

  # GitHub CLI: git usa gh para autenticarse (correr `gh auth login` una vez)
  programs.gh = {
    enable = true;
    gitCredentialHelper.enable = true;
  };

  programs.bash.enable = true;

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    history = {
      size = 10000;
      ignoreDups = true;
    };
  };

  # Prompt de Starship (se integra solo con zsh)
  programs.starship = {
    enable = true;
    enableZshIntegration = true;
  };

  # Extensiones de GNOME (se instalan y activan solas)
  programs.gnome-shell = {
    enable = true;
    extensions = [
      { package = pkgs.gnomeExtensions.dash-to-dock; }
      { package = pkgs.gnomeExtensions.appindicator; }
    ];
  };

  dconf.settings = {
    # Fuente monoespaciada del sistema (la usa Console) con íconos para Starship
    "org/gnome/desktop/interface" = {
      monospace-font-name = "JetBrainsMono Nerd Font 11";
    };

    # Botón de encendido: mostrar el menú de apagado en vez de suspender/bloquear
    "org/gnome/settings-daemon/plugins/power" = {
      power-button-action = "interactive";
    };

    "org/gnome/shell/extensions/dash-to-dock" = {
      dock-position = "BOTTOM";
      dock-fixed = false;   # no siempre visible
      autohide = true;      # aparece al pasar el mouse por el borde
      intellihide = false;  # no depende de las ventanas
    };
  };

  programs.home-manager.enable = true;

  # No cambiar: versión con la que se empezó a usar Home Manager.
  home.stateVersion = "26.11";
}
