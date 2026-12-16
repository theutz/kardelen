{lib, ...}: {
  config.vim.utility.smart-splits.enable = false;
  config.vim.utility.smart-splits.keymaps =
    {
      left = "h";
      down = "j";
      up = "k";
      right = "l";
    }
    |> lib.mapAttrs' (n: v: lib.nameValuePair "swap_buf_${n}" "<localleader>${v}");
}
