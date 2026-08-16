{ config, pkgs, ...}: {

  home.enableNixpkgsReleaseCheck = false;

  imports = [
    ./editor.nix
  ];

  home.packages = with pkgs; [
    ###########################
    # NORMAL TOOLS
    ###########################
    opentofu
    uv
    lsd
    bat
    thunderbird
    ripgrep
    ddgr
    tea
    mullvad-browser
    lolcat
    cowsay
    gitui
    bashly
    fastfetch
    go
    cargo
    hugo
    notesnook
    gimp
    xxd
    vscodium
    claude-code

    # editor tools

    lua-language-server
    nil
    pyright
    gopls

    ###########################
    # CYBER TOOLS
    ###########################
    ghidra
    pwncat
    elfutils
    aflplusplus
    burpsuite
    # steghide
    feroxbuster
    ffuf
    thc-hydra
    hashcat
    john
    metasploit
    nmap
    binwalk
    # samba
    enum4linux
    polenum
    exiftool
    # sqlmap
    subfinder
    lftp
    rustscan
    nuclei
    pwninit
  ];
  
  programs.git = {
    enable = true;
    settings = {
      init.defaultBranch = "main";
      user.name = "0xffgr1d";
      user.email = "tinhat@tutanota.de";
    };
  };

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    oh-my-zsh = {
      enable = true;
      theme = "robbyrussell";
      plugins = [
        "git"
	"git-prompt"
	"colored-man-pages"
	"nmap"
	"vi-mode"
      ];
    };
    shellAliases = {
      editnix = "nvim ~/.nixdots";
      nbuild = "(cd ~/.nixdots/ && sudo nixos-rebuild switch --impure --flake .)";
      nredo = "nix-collect-garbage -d; sudo nix-collect-garbage -d; sudo rm -rf system*; sudo nixos-rebuild boot; rm -rf ~/.cache ~/.npm ~/.compose-cache; history -c ; shred -u -n 9 -z -f -v ~/.zsh_history ~/.zcomp*; reboot";
      nclean = "nix-collect-garbage -d; sudo nix-collect-garbage -d";
      p = "clear; pi";
      v = "nvim";
      sv = "sudo nvim";
      c = "clear";
      x = "exit";
      see = "bat";
      ls = "lsd";
      gt = "gitui";
      lerestart = "clear; cowsay -f dragon \"Cleaning the bathroom\" | lolcat ; rm -rf ~/.cache ~/.ansible ~/.librewolf ; history -c ; shred -u -n 9 -z -f -v ~/.zsh_history ~/.zcomp*";
      lego = "clear; cowsay -f dragon \"Die if you leave\" | lolcat ; rm -rf ~/.cache ~/.ansible ~/.librewolf ; history -c ; shred -u -n 9 -z -f -v ~/.zsh_history ~/.zcomp* ~/.xorg*; sudo shutdown -P now";
      rebuild_sys = "(printf '[*] Attempting Flake Update\n\n' ; cd ~/.nixdots/ && nix flake update && sudo nixos-rebuild switch --impure --flake .)";
      mux = "tmux new -t SERVER";
    };
    envExtra = ''
      export GPG_TTY=$(tty)
      export PATH=$PATH:$HOME/.local/bin
      fastfetch
      cowsay -f tux "Hello master, what we doin today?" | lolcat
    '';
  };

  programs.tmux = {
    enable = true;
    secureSocket = true;
    shortcut = "s";
    keyMode = "vi";
    extraConfig = ''
      bind-key -T prefix k clear-history
    '';
    plugins = with pkgs; [
      tmuxPlugins.yank
      tmuxPlugins.sensible
      tmuxPlugins.vim-tmux-navigator
    ];
  };

  home.stateVersion = "26.05";
}
