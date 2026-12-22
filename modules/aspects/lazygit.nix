{
  den.aspects.lazygit = {
    homeManager = {
      programs.lazygit = {
        enable = true;
        settings = {
          disableStartupPopups = true;
          notARepository = "skip";
          promptToReturnFromSubprocess = false;
          git = {
            commit.signOff = true;
            overrideGpg = true;
            parseEmoji = true;
            pagers = [{useExternalDiffGitConfig = false;}];
          };
          gui = {
            border = "rounded";
            expandFocusedSidePanel = true;
            nerdFontsVersion = "3";
            showBottomLine = false;
            showCommandLog = true;
            showRandomTip = false;
          };
        };
      };
    };
  };
}
