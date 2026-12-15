{pkgs, ...}: {
  config.vim.utility.snacks-nvim.enable = true;
  config.vim.utility.snacks-nvim.setupOpts.picker.enabled = true;

  config.vim.extraPackages = with pkgs; [ripgrep];

  config.vim.keymaps = [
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
          function ()
                  Snacks.picker.grep()
          end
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
          function ()
                  Snacks.picker.buffers()
          end
        '';
    }
  ];
}
