{lib, ...}: {
  config.vim.utility.smart-splits.enable = true;
  config.vim.utility.smart-splits.keymaps =
    {
      left = "h";
      down = "j";
      up = "k";
      right = "l";
    }
    |> lib.mapAttrs' (n: v: lib.nameValuePair "swap_buf_${n}" "<localleader>${v}");
}
