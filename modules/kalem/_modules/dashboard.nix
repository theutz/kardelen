{lib, ...}: {
  config.vim.dashboard.dashboard-nvim.enable = true;

  config.vim.dashboard.dashboard-nvim.setupOpts = {
    theme = "hyper";
    config = {
      disable_move = false;
      packages.enable = false;
      shortcut = [
        {
          desc = "💾 Restore Session";
          key = "s";
          action =
            # lua
            ''
              vim.cmd("Persisted load")
            '';
        }
        {
          desc = " 🔭 Find Files";
          key = "f";
          action =
            lib.mkLuaInline
            # lua
            ''
              function () Snacks.picker.smart() end
            '';
        }
        {
          desc = "🔬 Grep in Files";
          key = "g";
          action =
            lib.mkLuaInline # lua
            
            ''
              function () Snacks.picker.grep() end
            '';
        }
      ];
      header = [
        ""
        ""
        "╦╔═╔═╗╦  ╔═╗╔╦╗"
        "╠╩╗╠═╣║  ║╣ ║║║"
        "╩ ╩╩ ╩╩═╝╚═╝╩ ╩"
        "a neovim config"
        ""
      ];
      project = {
        enable = true;
        limit = 8;
        icon = "🗂️";
        label = " Projects:";
        action =
          lib.mkLuaInline # lua
          
          ''
            function (path)
              Snacks.picker.files({ cwd = path })
            end
          '';
      };
      mru = {
        enable = true;
        limit = 10;
        icon = "📜";
        label = " Most Recently Used:";
        cwd_only = true;
      };
      footer = {};
    };
  };
}
