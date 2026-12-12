{ config, pkgs, ... }:

{
  home.username = "koune_z";
  home.homeDirectory = "/home/koune_z";

  home.packages = with pkgs; [
    chromium
    claude-code
    btop
    nerd-fonts.jetbrains-mono
    nixd        # servidor de lenguaje para .nix (lo usa VSCodium)
    nixfmt      # formateador de .nix
    wget
    curl
    unzip
    bat
    eza
    vim
    p7zip
    fd
    lazygit
    tree
    pciutils    # lspci
    spotify
    fastfetch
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

  # VSCodium: extensiones declaradas aquí; las instaladas a mano desde el panel también funcionan
  programs.vscode = {
    enable = true;
    package = pkgs.vscodium;
    profiles.default = {
      extensions = with pkgs.vscode-extensions; [
        # Nix
        jnoortheen.nix-ide

        # JS/TS: siprocu (Next.js + Express) y sagel-frontend (Vite + React)
        dbaeumer.vscode-eslint
        esbenp.prettier-vscode
        bradlc.vscode-tailwindcss
        prisma.prisma

        # Python: sagel-backend (FastAPI)
        ms-python.python
        detachhead.basedpyright   # reemplazo libre de Pylance
        charliermarsh.ruff

        # Contenedores, configuración y git
        docker.docker
        redhat.vscode-yaml
        mikestead.dotenv
        usernamehw.errorlens
        eamodio.gitlens
      ];
      userSettings = {
        "nix.enableLanguageServer" = true;
        "nix.serverPath" = "nixd";
        "editor.formatOnSave" = true;
        "editor.defaultFormatter" = "esbenp.prettier-vscode";
        "[python]" = {
          "editor.defaultFormatter" = "charliermarsh.ruff";
        };
        "[nix]" = {
          "editor.defaultFormatter" = "jnoortheen.nix-ide";
        };
        "nix.serverSettings" = {
          nixd.formatting.command = [ "nixfmt" ];
        };
      };
    };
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

  # fzf con atajos en zsh: Ctrl+R (historial), Ctrl+T (archivos), Alt+C (carpetas)
  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
    # Usar fd: respeta .gitignore (oculta node_modules, .git, etc.)
    defaultCommand = "fd --type f";
    fileWidgetCommand = "fd --type f";
    changeDirWidgetCommand = "fd --type d";
  };

  # Extensiones de GNOME (se instalan y activan solas)
  programs.gnome-shell = {
    enable = true;
    extensions = [
      { package = pkgs.gnomeExtensions.dash-to-dock; }
      { package = pkgs.gnomeExtensions.appindicator; }
      { package = pkgs.gnomeExtensions.quick-settings-audio-panel; }
      { package = pkgs.gnomeExtensions.gtile; }
      { package = pkgs.gnomeExtensions.clipboard-indicator; }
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

  # Claude Code: reglas globales desde el store (Claude no las modifica)
  home.file.".claude/CLAUDE.md".source = ../claude/CLAUDE.md;
  # settings.json enlazado directo al repo: Claude Code escribe en él (/config, permisos)
  home.file.".claude/settings.json".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/Projects/dotfiles/claude/settings.json";

  programs.home-manager.enable = true;

  # No cambiar: versión con la que se empezó a usar Home Manager.
  home.stateVersion = "26.11";
}
