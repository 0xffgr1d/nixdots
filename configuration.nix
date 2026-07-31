{ config, pkgs, ... }:

{

  imports =
    [
      /etc/nixos/hardware-configuration.nix
      ./config/nixfiles/boot.nix
      ./config/nixfiles/network.nix
      ./config/nixfiles/settings.nix
      ./config/nixfiles/software.nix
      ./config/nixfiles/security.nix
    ];

  nix.settings.experimental-features = ["nix-command" "flakes"];
  services.displayManager.ly.enable = true;
  services.xserver = {
    enable = true;
    xkb = {
      layout = "us";
      variant = "";
    };
    windowManager.dwm = {
      enable = true;
      package = pkgs.dwm.overrideAttrs {
        src = ./config/dwm;
      };
    };
  };

  # Change this!
  users.users."asantiago" = {
    isNormalUser = true;
    description = "Antone Santiago";
    extraGroups = [ "networkmanager" "wheel" ];
    shell = pkgs.zsh;
  };
  programs.nix-ld.enable = true;
  system.stateVersion = "26.05";

  programs.neovim = {
    enable = true;
    defaultEditor = true;
  };
  programs.zsh.enable = true;
  
}
