{ pkgs, ... }:
{
  home.packages = with pkgs; [
    papirus-icon-theme
    gnome-calculator
    gnome-bluetooth
    gnome-clocks
    gnome-tweaks
    gnome-system-monitor
    gnome-text-editor
    gnome-terminal
    font-manager
    nautilus
    celluloid
    decibels
    papers
    loupe
    eyedropper
    kooha

    shortwave
    qbittorrent
    chatterino2
    figma-linux
    vivaldi
    google-chrome
    hydrapaper
    zoom-us
    telegram-desktop
    neovim
    tig

    gnomeExtensions.arcmenu
    gnomeExtensions.status-area-horizontal-spacing
    gnomeExtensions.blur-my-shell
    gnomeExtensions.just-perfection
    gnomeExtensions.uppercase-input-source-indicator
    gnomeExtensions.quake-terminal
    gnomeExtensions.tiling-shell
    gnomeExtensions.draw-on-gnome
    unstable.gnomeExtensions.status-tray

    # fonts
    dejavu_fonts
    nerd-fonts.ubuntu-mono
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-cjk-serif
    corefonts
    vista-fonts
    roboto
  ];

  programs.fzf = {
    enable = true;
    enableFishIntegration = true;
    defaultOptions = [
      "--style full"
      "--no-scrollbar"
      "--border none"
      "--list-border sharp"
      "--input-border sharp"
      "--header-border sharp"
      "--preview-border sharp"
      "--layout reverse"
      "--color=pointer:#76946A"
    ];
  };

  programs.vscode = {
    enable = true;
    package = pkgs.unstable.vscode;
  };

  programs.obs-studio = {
    enable = true;
    package = pkgs.obs-studio.override {
      cudaSupport = true;
    };
    plugins = with pkgs.obs-studio-plugins; [
      wlrobs
      obs-pipewire-audio-capture
      obs-vkcapture
      obs-move-transition
    ];
  };

  programs.firefox = {
    enable = true;
  };

  programs.keepassxc = {
    enable = true;
  };

  programs.thunderbird = {
    enable = true;
  };

  programs.qutebrowser = {
    enable = true;
    extraConfig = ''
      #c.window.hide_decoration = True;
      c.fonts.tabs.selected = "14pt Ubuntu Mono"
      c.tabs.padding = {'top': 5, 'bottom': 5, 'right': 0, 'left': 0}
    '';
  };
}
