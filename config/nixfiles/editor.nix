{ config, pkgs, ... }: {

  programs.neovim = {
    enable = true;
    defaultEditor = true;
    withNodeJs = true;
    withPython3 = true;
    vimAlias = true;
    viAlias = true;
    plugins = with pkgs.vimPlugins; [
      syntastic
      vim-gitgutter
      fzf-lua
      markdown-preview-nvim
      vim-tmux-navigator

      # lsp
      nvim-lspconfig
    ];
    initLua = ''
      vim.g.mapleader = " "
      vim.g.maplocalleader = " "
      vim.opt.relativenumber = true
      vim.opt.number = true

      vim.keymap.set("n", "<leader><leader>", "<cmd>FzfLua files<CR>", { silent = true, desc = "FzfLua files" })
      vim.keymap.set("n", "<leader>q", "<cmd>q<CR>", { silent = true, desc = "Quit Neovim" })
      vim.keymap.set("n", "<leader>bd", "<cmd>bd<CR>", { silent = true, desc = "Kill a buffer" })

      vim.lsp.enable("lua_ls")
      vim.lsp.enable("nil_ls")
      vim.lsp.enable("pyright")
      vim.lsp.enable("gopls")
      vim.lsp.enable("clangd")
    '';
  };
  
}
