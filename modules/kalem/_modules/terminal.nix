{
  config.vim.utility.snacks-nvim.setupOpts.terminal.enabled = true;

  config.vim.keymaps = let
    base = {
      action =
        # lua
        ''
          function ()
                  Snacks.terminal(nil, { shell = "nu" })
          end 
        '';
      mode = ["n" "t"];
      lua = true;
    };
  in
    [
      {
        key = "<C-/>";
        desc = "Toggle Terminal";
      }

      {
        key = "<C-_>";
        desc = "which_key_ignore";
      }
    ]
    |> map (x: base // x);
}
