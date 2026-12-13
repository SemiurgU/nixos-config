{pkgs, ...}: {
  environment.variables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
    SYSTEMD_EDITOR = "nvim";
  };
  programs = {
    nvf.enable = true;
    nvf.settings = {
      vim = {
        viAlias = true;
        vimAlias = true;

        extraPackages = [
          pkgs.tree-sitter
          pkgs.gcc
          pkgs.llvm
          pkgs.rust-analyzer
          pkgs.cargo
          pkgs.rustc
          pkgs.lua
          pkgs.fd
        ];

        extraPlugins = {
          vimwiki = {
            package = pkgs.vimPlugins.vimwiki;
          };
        };

        globals = {
          vimwiki_list = [
            {
              path = "~/Projects/wiki/";
              syntax = "markdown";
              ext = ".md";
            }
          ];
          vimwiki_global_ext = 0;
        };

        options = {
          tabstop = 2;
          shiftwidth = 0;
          shiftround = true;
          expandtab = true;
          autoindent = true;
        };

        git.enable = true;
        git.octo-nvim.enable = true;
        telescope.enable = true;
        notify.nvim-notify.enable = true;

        terminal.toggleterm = {
          enable = true;
          mappings.open = "tt";
          lazygit.enable = true;
        };

        ui = {
          ui2.enable = true;
          colorful-menu-nvim.enable = true;
          colorizer.enable = true;
          dropbar-nvim.enable = true;
        };

        binds.whichKey.enable = true;
        statusline.lualine.enable = true;

        visuals = {
          fidget-nvim.enable = true;
          highlight-undo.enable = true;
          rainbow-delimiters.enable = true;
          hlargs-nvim.enable = true;
        };

        mini = {
          ai.enable = true;
          animate.enable = true;
          basics.enable = true;
          clue.enable = true;
          cmdline.enable = true;
          completion.enable = true;
          cursorword.enable = true;
          icons.enable = true;
          pairs.enable = true;
          splitjoin.enable = true;
        };

        utility = {
          oil-nvim = {
            enable = true;
            gitStatus.enable = true;
            setupOpts = {
              columns = [
                "icon"
                "size"
              ];
              delete_to_trash = true;
            };
          };
          snacks-nvim = {
            enable = true;
            setupOpts = {
              image = {
                enabled = true;
                formats = ["png" "jpg" "jpeg" "gif" "webp" "jxl"];
              };
              zen = {
                enabled = true;
                toggles = {
                  dim = true;
                  git_signs = false;
                  mini_diff_signs = false;
                };
                center = true;
                show = {
                  statusline = false;
                  tabline = false;
                };
              };
            };
          };

          nix-develop.enable = true;
          direnv.enable = true;
          undotree.enable = true;
          smart-splits.enable = true;
          auto-indent-nvim.enable = true;
        };

        treesitter = {
          enable = true;
          addDefaultGrammars = true;
          autotagHtml = true;
          grammars = pkgs.vimPlugins.nvim-treesitter.allGrammars;
        };

        formatter.conform-nvim.enable = true;

        lsp = {
          enable = true;
          formatOnSave = true;
          inlayHints.enable = true;
          otter-nvim.enable = true;
          lightbulb.enable = true;
          trouble.enable = true;
        };

        languages = {
          enableFormat = true;
          enableTreesitter = true;
          enableExtraDiagnostics = true;

          nix.enable = true;
          nix.lsp.servers = ["nixd"];

          markdown.enable = true;
          markdown.lsp.servers = ["markdown-oxide"];
          markdown.format.type = ["prettier"];
          markdown.extensions.render-markdown-nvim.enable = true;

          lua.enable = true;
          lua.extraDiagnostics.enable = true;

          typst.enable = true;
          typst.extensions.typst-preview-nvim.enable = true;

          rust.enable = true;
          rust.extensions.crates-nvim.enable = true;

          go.enable = true;
          go.extensions.gopher-nvim.enable = true;

          html.enable = true;
          css.enable = true;

          python = {
            enable = true;
            lsp = {
              enable = true;
              servers = ["basedpyright"];
            };
            format = {
              enable = true;
              type = ["ruff"];
            };
          };
        };

        theme = {
          enable = true;
          name = "everforest";
          style = "hard";
          transparent = false;
        };
        keymaps = [
          {
            key = "<leader>u";
            mode = "n";
            action = ":UndotreeToggle<CR>";
            silent = true;
            desc = "Toggle Undotree";
          }

          {
            key = "<leader>cc";
            mode = "n";
            action = ":ColorizerToggle<CR>";
            silent = true;
            desc = "Toggle Colorizer";
          }

          {
            key = "-";
            mode = "n";
            action = ":Oil<CR>";
            silent = true;
            desc = "Open Oil (File Explorer)";
          }
          {
            key = "<leader>z";
            mode = "n";
            lua = true;
            silent = true;
            action = "function() Snacks.zen() end";
            desc = "Toggle Zen Mode";
          }
          {
            key = "<leader>Z";
            mode = "n";
            lua = true;
            silent = true;
            action = "function() Snacks.zen.zoom() end";
            desc = "Toggle Zen Zoom";
          }
        ];
      };
    };
    direnv.enable = true;
    direnv.nix-direnv.enable = true;
  };
}
