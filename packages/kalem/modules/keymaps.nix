{lib, ...}: {
  vim.binds.whichKey.register = {
    "<leader>q" = "Quit & Session";
  };

  vim.keymaps =
    [
      {
        key = "j";
        mode = ["n" "x"];
        action = "gj";
        desc = "Visual line down";
      }
      {
        key = "k";
        mode = ["n" "x"];
        action = "gk";
        desc = "Visual line up";
      }
      {
        key = "<C-s>";
        mode = ["n" "x" "i" "s"];
        action = "<cmd>w<cr><esc>";
        desc = "Save File";
      }
      {
        key = "<leader>qq";
        mode = ["n"];
        action = "<cmd>wqa<cr>";
        desc = "Save All & Quit";
      }
      {
        key = "<leader>bb";
        mode = ["n"];
        action = "<cmd>e #<cr>";
        desc = "Switch to other buffer";
      }
      {
        key = "<leader>`";
        mode = ["n"];
        action = "<cmd>e #<cr>";
        desc = "Switch to other buffer";
      }
      {
        key = "<leader>bD";
        mode = ["n"];
        action = "<cmd>bd<cr>";
        desc = "Delete buffer and window";
      }
    ]
    ++ (["<" ">"]
      |> lib.map (key: {
        inherit key;
        mode = ["x"];
        desc = "Indent ${key} (better)";
        action = "${key}gv";
      }));
}
