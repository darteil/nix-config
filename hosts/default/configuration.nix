{ pkgs, outputs, config, ... }:

{
  nixpkgs = {
    overlays = [
      outputs.overlays.unstable-packages
      outputs.overlays.openmw-052
      # outputs.overlays.chrome-wayland
    ];
    config = {
      allowUnfree = true;
    };
  };

  imports = [
    ./hardware-configuration.nix
    ./nvidia.nix
    ./packages.nix
  ];

  services.xserver.enable = true;
  services = {
    displayManager.gdm.enable = true;
    desktopManager.gnome.enable = true;
  };

  services.gnome.core-apps.enable = false;
  services.gnome.core-developer-tools.enable = false;
  services.gnome.games.enable = false;

  virtualisation = {
    podman = {
      enable = true;
      defaultNetwork.settings.dns_enabled = true;
    };
  };

  # virtualisation = {
  #   docker = {
  #     enable = true;
  #     rootless = {
  #       enable = true;
  #       setSocketVariable = true;
  #     };
  #   };
  # };

  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  boot.loader = {
    grub = {
      enable = true;
      device = "nodev";
      efiSupport = true;
      useOSProber = true;
      gfxmodeEfi = "1920x1080";
      splashImage = null;
      default = 2;
      extraConfig = ''
        set gfxpayload=keep
      '';
    };
    efi.canTouchEfiVariables = true;
  };

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  networking = {
    hostName = "${config.var.username}-pc";
    networkmanager = {
      enable = true;
    };
  };

  # networking.firewall = {
  #   enable = true;
  #   allowedTCPPorts = [ 80 443 ];
  # };

  time = {
    timeZone = "Asia/Tomsk";
    hardwareClockInLocalTime = true;
  };

  i18n = {
    defaultLocale = "en_US.UTF-8";
    extraLocaleSettings = {
      LC_ADDRESS = "ru_RU.UTF-8";
      LC_IDENTIFICATION = "ru_RU.UTF-8";
      LC_MEASUREMENT = "ru_RU.UTF-8";
      LC_MONETARY = "ru_RU.UTF-8";
      LC_NAME = "ru_RU.UTF-8";
      LC_NUMERIC = "ru_RU.UTF-8";
      LC_PAPER = "ru_RU.UTF-8";
      LC_TELEPHONE = "ru_RU.UTF-8";
      LC_TIME = "ru_RU.UTF-8";
    };
  };


  fonts = {
    packages = with pkgs; [
      ubuntu-classic
    ];
  };

  users.users.${config.var.username} = {
    isNormalUser = true;
    description = "Romanov Yuri";
    extraGroups = [ "networkmanager" "wheel" "audio" "podman" ];
    shell = pkgs.fish;
  };

  xdg.portal = {
    enable = true;
    wlr.enable = true;
    xdgOpenUsePortal = true;
  };

  programs.fish = {
    enable = true;
  };

  programs.nix-ld = {
    enable = true;
  };

  programs.dconf = {
    enable = true;
  };

  programs.throne = {
    enable = true;
    tunMode = {
      enable = true;
    };
  };

  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = true;
    };
  };

  # For org.gtk.Settings.FileChooser error
  # environment.extraInit = ''
  #   export XDG_DATA_DIRS="$XDG_DATA_DIRS:${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}"
  # '';
  environment.shells = with pkgs; [ fish ];
  environment.variables = {
    QT_QPA_PLATFORMTHEME = "gtk3";
    MUTTER_DEBUG_DISABLE_HW_CURSORS = 1;
    XDG_CONFIG_HOME = "$HOME/.config";
    # QT_WAYLAND_DISABLE_WINDOWDECORATION = 1;
  };
  system.stateVersion = "25.11";
}
