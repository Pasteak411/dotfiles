{ config, lib, pkgs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

  time.timeZone = "Europe/Paris";

  i18n.defaultLocale = "en_US.UTF-8";
  console = {
    font = "CaskaydiaMono Nerd Font";
    # keyMap = "fr";
    useXkbConfig = true;
  };

  services.xserver.xkb = {
    layout = "fr";
  };

  nixpkgs.config.allowUnfree = true;  
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  users.users.pasteak = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    shell = pkgs.fish;
    packages = with pkgs; [

      ## Softwares ##
      librewolf
      brave-origin
      obsidian
      gimp
      kdePackages.dolphin

      ## LazyVim ##
      vimPlugins.LazyVim
      vimPlugins.compiler-nvim
      tree-sitter
      fzf
      ripgrep
      fd
      gcc
      glib
      kdePackages.kio
      trash-cli
      tectonic
      ghostscript
      mermaid-cli
      luarocks

      ## Tools ##
      kitty
      quickshell
      tree
      curl
      zip
      unzip
      rar
      unrar
      wofi
      btop
      hyprpaper
      swaynotificationcenter
      nwg-look
      gsettings-desktop-schemas

      ## Misc ##
      hyprpolkitagent
      qt5.qtwayland
      qt5.qttools
      qt5.qtbase
      qt5.qtsvg
      qt6.qtwayland
      qt6.qttools
      qt6.qtbase
      qt6.qtsvg
      kdePackages.qtdeclarative
      python316
      torch
      jq

      ## Temp #
    ];
  };

  environment.systemPackages = with pkgs; [

  ];

  ## Window Managers ##
  programs.sway.enable = true;
  programs.hyprland = {
    enable = true;
    portalPackage = pkgs.xdg-desktop-portal-hyprland;
  };

  ## Softwares ##
  services.displayManager.ly.enable = true;
  services.hardware.openrgb = {
    enable = true;
    startupProfile = "Main.json";
    package = pkgs.openrgb-with-all-plugins;
    motherboard = "amd";
  };

  ## Tools ##
  programs.fish.enable = true;
  programs.git.enable = true;
  programs.yazi.enable = true;
  programs.vim = {
    enable = true;
    package = pkgs.vim-full;
  };
  programs.neovim.enable = true;
  programs.lazygit.enable = true;

  ## Thunar ##
  programs.thunar.enable = true;
  programs.xfconf.enable = true; # Save preferences
  services.gvfs.enable = true; # Mount, trash, and other functionalities
  services.tumbler.enable = true; # Thumbnail support for images

  ## Utils ##
  programs.nix-ld.enable = true;
  services.openssh.enable = true;
  services.libinput.enable = true;
  security.polkit.enable = true;
  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };
  xdg.portal = {
    enable = true;
    config.x-cinnamon = {
      default = [
        "xapp"
        "gtk"
      ];
    };
  };

  ## Customization ##

  qt = {
    enable = true;
    platformTheme = "qt5ct";
    style = "kvantum";
  };

  fonts.packages = with pkgs; [
    nerd-fonts.caskaydia-mono
  ];

  environment.variables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
  };

  nix.gc = {
    automatic = true;
    dates = "daily";
    options = "--delete-older-than 10d";
  };

  ## GPU ##

  # services.xserver.videoDrivers = ["nvidia"];
  # hardware.graphics = {
  #   enable = true;
  # };
  # hardware.nvidia = {
  #   open = false;
  #   modesetting.enable = true;
  #   nvidiaSettings.enable = true;
  #   package = config.boot.kernelPackages.nvidiaPackages.stable;
  # };

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  system.copySystemConfiguration = true;
  system.stateVersion = "26.11";
}
