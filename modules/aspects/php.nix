{
  den.aspects.php = {
    homeManager = {
      pkgs,
      config,
      ...
    }: let
      # Same release as brew, plus the extensions brew's build compiles in that
      # nixpkgs leaves out, so `php -m` matches what was there before. Except
      # pdo_dblib (SQL Server via FreeTDS), marked broken in nixpkgs, and the
      # plain odbc extension, which nixpkgs doesn't package (pdo_odbc is on).
      php = pkgs.php86.buildEnv {
        extensions = {
          enabled,
          all,
        }:
          enabled
          ++ (with all; [
            # keep-sorted start
            bz2
            dba
            ffi
            shmop
            snmp
            sysvmsg
            sysvshm
            tidy
            xsl
            # keep-sorted end
          ]);

        # Brew loaded PHP's php.ini-development; nixpkgs loads no php.ini. These
        # are the settings where that changes behavior (the rest only differ
        # in how "off" is spelled). The MySQL sockets default to a Linux path
        # without this.
        extraConfig = ''
          error_reporting = E_ALL
          log_errors = On
          short_open_tag = Off
          variables_order = "GPCS"
          request_order = "GP"
          enable_dl = Off
          session.gc_divisor = 1000
          mysqlnd.collect_memory_statistics = On
          mysqli.default_socket = /tmp/mysql.sock
          pdo_mysql.default_socket = /tmp/mysql.sock
        '';
      };
    in {
      home.packages = [
        php
        php.packages.composer
      ];

      # Binaries from `composer global require` (e.g. statamic).
      home.sessionPath = ["${config.xdg.configHome}/composer/vendor/bin"];
    };
  };
}
