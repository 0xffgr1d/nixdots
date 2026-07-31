{ config, pkgs, ... }: {

  programs.neovim = {
    enable = true;
    defaultEditor = true;
    withNodeJs = true;
    withPython3 = true;
    vimAlias = true;
    viAlias = true;
    plugins = with pkgs.vimPlugins; [
      vim-nix
      syntastic
      vim-gitgutter
      fzf-lua
      markdown-preview-nvim
      vim-tmux-navigator

      # tofu
      vim-terraform
      vim-terraform-completion

      # COMPLETION
      blink-cmp
      blink-indent
    ];
    initLua = ''
      vim.g.mapleader = " "
      vim.g.maplocalleader = " "
      vim.opt.relativenumber = true
      vim.opt.number = true

      vim.keymap.set("n", "<leader><leader>", "<cmd>FzfLua files<CR>", { silent = true, desc = "FzfLua files" })
      vim.keymap.set("n", "<leader>q", "<cmd>q<CR>", { silent = true, desc = "Quit Neovim" })
    '';
  };
  
}
