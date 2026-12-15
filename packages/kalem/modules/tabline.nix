{lib, ...}: {
  vim = {
    startPlugins = ["bufdelete-nvim"];
    tabline.nvimBufferline = {
      enable = true;

      # LazyVim's <leader>b* keys are mostly nvf defaults already;
      # these are the defaults shown for clarity.
      mappings = {
        cycleNext = "<leader>bn";
        cyclePrevious = "<leader>bp";
        pick = "<leader>bc";
        closeCurrent = null;
        sortByExtension = "<leader>bse";
        sortByDirectory = "<leader>bsd";
        sortById = "<leader>bsi";
        moveNext = "<leader>bmn";
        movePrevious = "<leader>bmp";
      };

      setupOpts.options = {
        mode = "buffers";
        diagnostics = "nvim_lsp";
        always_show_bufferline = true;
        numbers = "none";
        separator_style = "thin";
        indicator.style = "underline";
        show_buffer_icons = true;
        show_buffer_close_icons = true;

        close_command =
          lib.generators.mkLuaInline
          # lua
          ''
            function(bufnum)
              require("bufdelete").bufdelete(bufnum, false)
            end
          '';
        right_mouse_command =
          lib.generators.mkLuaInline
          # lua
          ''
            function(bufnum)
              require("bufdelete").bufdelete(bufnum, false)
            end
          '';

        diagnostics_indicator =
          lib.generators.mkLuaInline
          # lua
          ''
            function(_, _, diag)
              local ret = (diag.error and " " .. diag.error or "")
                       .. (diag.warning and " " .. diag.warning or "")
              return vim.trim(ret)
            end
          '';

        offsets = [
          {
            filetype = "neo-tree";
            text = "Neo-tree";
            highlight = "Directory";
            text_align = "left";
          }
          {filetype = "snacks_layout_box";}
        ];
      };
    };

    keymaps = [
      {
        mode = "n";
        key = "<S-h>";
        action = "<cmd>BufferLineCyclePrev<cr>";
        desc = "Prev Buffer";
        silent = true;
      }
      {
        mode = "n";
        key = "<S-l>";
        action = "<cmd>BufferLineCycleNext<cr>";
        desc = "Next Buffer";
        silent = true;
      }
      {
        mode = "n";
        key = "[b";
        action = "<cmd>BufferLineCyclePrev<cr>";
        desc = "Prev Buffer";
        silent = true;
      }
      {
        mode = "n";
        key = "]b";
        action = "<cmd>BufferLineCycleNext<cr>";
        desc = "Next Buffer";
        silent = true;
      }
      {
        mode = "n";
        key = "[B";
        action = "<cmd>BufferLineMovePrev<cr>";
        desc = "Move buffer prev";
        silent = true;
      }
      {
        mode = "n";
        key = "]B";
        action = "<cmd>BufferLineMoveNext<cr>";
        desc = "Move buffer next";
        silent = true;
      }
      {
        mode = "n";
        key = "<leader>bo";
        action = "<cmd>BufferLineCloseOthers<cr>";
        desc = "Close other buffers";
      }
    ];
  };
}
