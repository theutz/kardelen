{lib, ...}: {
  vim.utility.yazi-nvim = {
    enable = true;
    mappings = {
      openYazi = "<leader>e";
      openYaziDir = "<leader>E";
      yaziToggle = "<leader>-";
    };
    setupOpts = {
      open_for_directories = true;
      open_multiple_tabs = true;
      keymaps = {
        open_file_in_vertical_split = "<c-v>";
        open_file_in_horizontal_split = "<c-s>";
        grep_in_directory = "<c-f>";
      };
      integrations = {
        grep_in_directory =
          lib.mkLuaInline # lua
          
          ''
            function (dir)
              Snacks.picker.files({ cwd = dir })
            end
          '';
      };
    };
  };

  vim.globals.loaded_netrwPlugin = 1;
}
