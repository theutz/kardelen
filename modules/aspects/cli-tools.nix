{
  # Plain CLI packages with no home-manager module and no config to manage.
  # Tools with a module or settings get their own aspect instead.
  den.aspects.cli-tools = {
    homeManager = {pkgs, ...}: {
      home.packages = with pkgs; [
        # keep-sorted start
        _7zz # brew: sevenzip
        age
        curl
        doggo
        glow
        hivemind
        hut
        just
        linode-cli
        mtr
        opentofu
        overmind
        resvg
        revdiff
        rsync
        unzip
        wget
        zmx
        # keep-sorted end
      ];
    };
  };
}
