{ ... }:
{
  flake.modules.homeManager.dev-nvim = { config, pkgs, flake-input, ... }: {
    #<leader>e → explorer
    #<leader>f → files/search
    #<leader>g → git
    #<leader>l → LSP

    theme.templates.nvim = {
      input = ../../../nvim/nvim-theme-matugen.lua;
      outputName = "nvim-theme-matugen.lua";
      outputDir = "${config.xdg.configHome}/nvim/lua";
      postHook = "${pkgs.procps}/bin/pkill -SIGUSR1 nvim";
    };

    programs.neovim = {
      #legacy
      withRuby = false;
      withPython3 = false;

      enable = true;
      defaultEditor = true;
      viAlias = true;
      vimAlias = true;
      initLua = "require('config')"; # keep empty, we symlink config instead
      plugins = with pkgs.vimPlugins; [
        telescope-nvim
        telescope-fzf-native-nvim
        telescope-ui-select-nvim

        harpoon2

        which-key-nvim

        nvim-lspconfig

        vim-tmux-navigator

        undotree

        comment-nvim

        rainbow-delimiters-nvim

        flash-nvim

        nvim-web-devicons

        indent-blankline-nvim

        gitsigns-nvim
        diffview-nvim

        lualine-nvim
        #themeing
        base16-nvim

        copilot-lua

        nvim-lint
        conform-nvim

        #completion
        nvim-cmp
        cmp-nvim-lsp
        luasnip
        cmp_luasnip
        cmp-path
        cmp-buffer
        friendly-snippets
        lspkind-nvim
        nvim-autopairs

        #rendering
        render-markdown-nvim

        (nvim-treesitter.withPlugins (p: [
          p.bash
          p.fish
          p.json
          p.lua
          p.make
          p.markdown
          p.markdown_inline
          p.nix
          p.regex
          p.toml
          p.vim
          p.vimdoc
          p.xml
          p.yaml
        ]))
        #nvim-treesitter.withAllGrammar
      ];
    };

    home.packages = with pkgs; [
      # lang servers
      nixd
      lua-language-server
      bash-language-server
      vscode-langservers-extracted
      yaml-language-server
      pyright
      typescript-language-server
      clang-tools
      tombi

      # formaters
      ruff
      alejandra
      stylua
      prettier
      shfmt

      # linters
      statix
      deadnix
      eslint
      shellcheck
      yamllint
 
    ];

    xdg.configFile."nvim" = {
      source = ../../../nvim;
      recursive = true;
    };
  };
}
