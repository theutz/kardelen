{pkgs, ...}: {
  vim.utility.snacks-nvim = {
    enable = true;
    setupOpts = {
      picker = {
        enabled = true;
        win.input.wo.virtualedit = "all";
      };
      bufdelete = {
        enabled = true;
      };
    };
  };

  vim.extraPackages = with pkgs; [
    ripgrep
    fd
  ];

  vim.keymaps = [
    {
      key = "<leader><space>";
      desc = "Smart Find Files";
      lua = true;
      action =
        # lua
        ''
          function() Snacks.picker.smart() end
        '';
      mode = ["n"];
    }
    {
      key = "<leader>/";
      desc = "Grep";
      lua = true;
      action =
        # lua
        ''
          function () Snacks.picker.grep() end
        '';
      mode = ["n"];
    }
    {
      key = "<leader>,";
      desc = "Buffers";
      lua = true;
      mode = ["n"];
      action =
        # lua
        ''
          function () Snacks.picker.buffers() end
        '';
    }
    {
      mode = "n";
      key = "<leader>bo";
      lua = true;
      action =
        # lua
        ''function () Snacks.bufdelete.other() end'';
      desc = "Close other buffers";
    }
    {
      key = "<leader>bd";
      mode = ["n"];
      lua = true;
      desc = "Delete buffer";
      action =
        # lua
        ''function () Snacks.bufdelete() end'';
    }
  ];
}
