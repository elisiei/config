{ pkgs, config, ... }:
let
  c = config.lib.stylix.colors;
in
{
  programs.nixvim = {
    enable = true;
    defaultEditor = true;
    vimAlias = true;
    viAlias = true;

    colorschemes.base16 = {
      enable = true;
      colorscheme = {
        base00 = "#${c.base00}";
        base01 = "#${c.base01}";
        base02 = "#${c.base02}";
        base03 = "#${c.base03}";
        base04 = "#${c.base04}";
        base05 = "#${c.base05}";
        base06 = "#${c.base06}";
        base07 = "#${c.base07}";
        base08 = "#${c.base08}";
        base09 = "#${c.base09}";
        base0A = "#${c.base0A}";
        base0B = "#${c.base0B}";
        base0C = "#${c.base0C}";
        base0D = "#${c.base0D}";
        base0E = "#${c.base0E}";
        base0F = "#${c.base0F}";
      };
    };

    globals.mapleader = " ";

    opts = {
      number = true;
      relativenumber = true;
      signcolumn = "yes";
      cursorline = true;
      wrap = false;
      scrolloff = 6;
      sidescrolloff = 6;
      expandtab = true;
      shiftwidth = 2;
      tabstop = 2;
      smartindent = true;
      ignorecase = true;
      smartcase = true;
      incsearch = true;
      hlsearch = false;
      termguicolors = true;
      splitbelow = true;
      splitright = true;
      undofile = true;
      clipboard = "unnamedplus";
      updatetime = 250;
      timeoutlen = 400;
    };

    keymaps = [
      { mode = "n"; key = "<leader>w"; action = "<cmd>w<cr>"; options.desc = "Save"; }
      { mode = "n"; key = "<leader>q"; action = "<cmd>q<cr>"; options.desc = "Quit"; }
      { mode = "n"; key = "<leader>h"; action = "<cmd>nohlsearch<cr>"; options.desc = "Clear search"; }
      { mode = "n"; key = "<C-h>"; action = "<C-w>h"; options.desc = "Window left"; }
      { mode = "n"; key = "<C-j>"; action = "<C-w>j"; options.desc = "Window down"; }
      { mode = "n"; key = "<C-k>"; action = "<C-w>k"; options.desc = "Window up"; }
      { mode = "n"; key = "<C-l>"; action = "<C-w>l"; options.desc = "Window right"; }
      { mode = "n"; key = "<leader>ff"; action = "<cmd>Telescope find_files<cr>"; options.desc = "Find files"; }
      { mode = "n"; key = "<leader>fg"; action = "<cmd>Telescope live_grep<cr>"; options.desc = "Live grep"; }
      { mode = "n"; key = "<leader>fb"; action = "<cmd>Telescope buffers<cr>"; options.desc = "Buffers"; }
      { mode = "n"; key = "<leader>fh"; action = "<cmd>Telescope help_tags<cr>"; options.desc = "Help tags"; }
      { mode = "n"; key = "<leader>e"; action = "<cmd>Oil<cr>"; options.desc = "Oil"; }
      { mode = "n"; key = "<leader>n"; action = "<cmd>Neotree toggle<cr>"; options.desc = "Neo-tree"; }
      { mode = [ "n" "v" ]; key = "<leader>f"; action.__raw = ''
        function()
          require("conform").format({ async = true, lsp_fallback = true })
        end
      ''; options.desc = "Format"; }
    ];

    plugins = {
      web-devicons.enable = true;
      telescope.enable = true;
      oil.enable = true;
      neo-tree.enable = true;
      gitsigns.enable = true;
      lualine.enable = true;
      which-key.enable = true;
      nvim-autopairs.enable = true;

      cmp = {
        enable = true;
        autoEnableSources = true;
        settings = {
          sources = [
            { name = "nvim_lsp"; }
            { name = "path"; }
            { name = "buffer"; }
          ];
          mapping = {
            "<C-Space>" = "cmp.mapping.complete()";
            "<C-e>" = "cmp.mapping.abort()";
            "<CR>" = "cmp.mapping.confirm({ select = false })";
            "<Tab>" = "cmp.mapping.select_next_item()";
            "<S-Tab>" = "cmp.mapping.select_prev_item()";
          };
        };
      };

      lsp = {
        enable = true;
        servers = {
          nixd.enable = true;
          lua_ls.enable = true;
          bashls.enable = true;
          zls.enable = true;
          gopls.enable = true;
          ts_ls.enable = true;
          vls = {
            enable = true;
            package = null;
            cmd = [ "v" "ls" ];
            filetypes = [ "v" "vlang" ];
            rootMarkers = [ "v.mod" ".git" ];
          };
        };
        keymaps = {
          lspBuf = {
            gd = "definition";
            gr = "references";
            K = "hover";
            "<leader>rn" = "rename";
            "<leader>ca" = "code_action";
          };
          diagnostic = {
            "[d" = "goto_prev";
            "]d" = "goto_next";
            "<leader>ld" = "open_float";
          };
        };
      };

      conform-nvim = {
        enable = true;
        settings = {
          format_on_save = {
            lsp_fallback = true;
            timeout_ms = 500;
          };
          formatters_by_ft = {
            nix = [ "nixfmt" ];
            lua = [ "stylua" ];
            sh = [ "shfmt" ];
            bash = [ "shfmt" ];
            zig = [ "zigfmt" ];
            go = [ "gofmt" ];
            v = [ "v_fmt" ];
            javascript = [ "prettierd" "prettier" ];
            javascriptreact = [ "prettierd" "prettier" ];
            typescript = [ "prettierd" "prettier" ];
            typescriptreact = [ "prettierd" "prettier" ];
            json = [ "prettierd" "prettier" ];
            html = [ "prettierd" "prettier" ];
            css = [ "prettierd" "prettier" ];
          };
          formatters = {
            v_fmt = {
              command = "v";
              args = [ "fmt" "-w" "$FILENAME" ];
              stdin = false;
            };
          };
        };
      };
    };

    extraPackages = with pkgs; [
      ripgrep
      fd
      nixfmt
      stylua
      shfmt
      zig
      zls
      go
      gopls
      nodejs
      bun
      typescript-language-server
      prettierd
      prettier
      vlang
    ];
  };
}
