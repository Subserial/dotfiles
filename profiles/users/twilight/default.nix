{
  self,
  pkgs,
  lib,
  localPackages,
  ...
}:
with lib;
{
  nixpkgs.config.allowUnfree = mkDefault true;
  nixpkgs.config.rockSupport = true;
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  users.users.twilight = {
    isNormalUser = true;
    description = "TWI-01";
    shell = pkgs.zsh;
    extraGroups = [
      "networkmanager"
      "wheel"
      "podman"
    ];
  };

  # Required to source the necessary files for zsh
  programs.zsh.enable = true;

  home-manager.users.twilight = {
    imports = [
      "${self}/home-manager/keepassxc.nix"
      "${self}/home-manager/zsh.nix"
      ./hyprland.nix
    ];

    home = {
      username = "twilight";
      homeDirectory = "/home/twilight";
      packages = with pkgs; [
        appimage-run
        ffmpeg

        lutris
        steam
        prismlauncher

        kdePackages.kdenlive
        discord-canary
        gimp
        qbittorrent
        obs-studio
        pavucontrol
        vlc
        kdePackages.kate

        pkgsRocm.blender
        audacity

        alacritty
        thunar
        kdePackages.kcalc
        wofi
        dunst
        font-awesome

        pywal
        jq

        brightnessctl
        playerctl
        sshfs

        localPackages.pyzo
      ];
      sessionVariables = {
        EDITOR = "vim";
        VISUAL = "vim";
      };

      # file.".mozilla/firefox/defaultProfile/chrome".source = "${extraPackages.wavefox}/chrome";

      file.".config/hypr/paper".source = ./paper;
      file.".config/hypr/lock".source = ./lock;

      file.".config/scripts".source = "${self}/scripts";

      file.".icons/default".source = "${pkgs.vanilla-dmz}/share/icons/Vanilla-DMZ";

      enableNixpkgsReleaseCheck = true;
      stateVersion = "24.05";
    };

    programs.firefox = {
      enable = true;
      configPath = "/home/twilight/.config/mozilla/firefox";
      languagePacks = [ "en-US" ];
      profiles."defaultProfile" = {
        name = "Twilight";
        settings = {
          "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
        };
      };
    };

    programs.git = {
      enable = true;
      package = pkgs.gitFull;
      signing.format = null;
      settings = {
        user.name = "Subserial (TWI-01)";
        user.email = "me@subserial.website";
        core.editor = "vim";
        core.autocrlf = "input";
        init.defaultBranch = "main";
        credential.helper = [
          "cache --timeout=3600"
          "libsecret"
        ];
      };
    };

    programs.pywal.enable = true;
    xdg.mimeApps = {
      enable = true;
      associations.removed = {
        "inode/directory" = "kate.desktop";
      };
    };
  };
}
