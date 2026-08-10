{ config, pkgs, ... }: {

  nixpkgs.config.allowUnfree = true;
  environment.systemPackages = with pkgs; [
    binutils
    arandr
    zip
    unzip
    wget
    librewolf
    clang
    clang-tools
    gnumake
    gcc
    cmake
    pkg-config
    tealdeer
    xwallpaper
    lua
    tree
    file
    xsel
    openssl
    openvpn
    pwvucontrol
    lsof
    net-tools
    inetutils
    apparmor-utils
    apparmor-bin-utils
    nasm
    qemu

    (dmenu.overrideAttrs {
      src = ../dmenu;
    })
    (st.overrideAttrs {
      src = ../st;
    })

  ];

}
