{inputs, ...}: {
  den.aspects.finicky = {
    darwin.homebrew.casks = ["finicky"];

    homeManager = {
      config,
      lib,
      ...
    }: let
      secret = config.sops.secrets."finicky.json";
    in {
      imports = [inputs.sops-nix.homeManagerModules.sops];

      sops = {
        age.keyFile = "${config.xdg.configHome}/sops/age/keys.txt";

        # Edit with `sops secrets/finicky.json`.
        secrets."finicky.json" = {
          sopsFile = ../../secrets/finicky.json;
          format = "json";
          key = ""; # the whole file
        };
      };

      # The import must be absolute: Finicky resolves this file's symlink into
      # the nix store before bundling, so a relative path would point there.
      #
      # Finicky caches its bundle by config path and mtime, ignoring imports.
      # The hash gives this file a new store path whenever the secret changes.
      xdg.configFile."finicky/finicky.ts".text =
        # typescript
        ''
          // secret: ${builtins.hashFile "sha256" secret.sopsFile}
          import type { FinickyConfig } from "/Applications/Finicky.app/Contents/Resources/finicky.d.ts";
          import work from ${builtins.toJSON secret.path};

          const hostEndsWith = (domains: string[]) => (url: URL) =>
            domains.some((domain) => url.host.endsWith(domain));

          const withTestDomains = (domains: string[]) =>
            domains.flatMap((domain) => [domain, domain.replace(/\..+$/, ".test")]);

          export default {
            defaultBrowser: "Vivaldi",
            options: {
              checkForUpdates: true,
              keepRunning: true,
              hideIcon: true,
              logRequests: false,
            },
            handlers: [
              {
                match: [
                  (url) =>
                    [
                      "youtube.com",
                      "fastmail.com",
                      "reddit.com",
                      "bsky.app",
                      "lemmy.world",
                      "hachyderm.io",
                      "theutz.com",
                      "duolingo.com",
                    ].includes(url.host),
                ],
                browser: {
                  name: "Vivaldi",
                  profile: "Personal",
                },
              },
              {
                match: [
                  ...work.patterns,
                  hostEndsWith(work.services),
                  (url) => url.host.startsWith("localhost"),
                  hostEndsWith(withTestDomains(work.clients)),
                ],
                browser: {
                  name: "Google Chrome",
                },
              },
            ],
          } satisfies FinickyConfig;
        '';

      # Finicky watches the old store path, so it never notices a switch.
      # sops-nix decrypts in a launchd agent; wait for it before restarting.
      home.activation.restartFinicky =
        lib.hm.dag.entryAfter ["linkGeneration" "setupLaunchAgents" "sops-nix"]
        # bash
        ''
          finickyConfig=home-files/.config/finicky/finicky.ts
          if /usr/bin/pgrep -x Finicky >/dev/null \
            && ! cmp -s "''${oldGenPath:-}/$finickyConfig" "$newGenPath/$finickyConfig"; then
            if [[ -v DRY_RUN ]]; then
              echo "Would restart Finicky"
            else
              finickySecretReady=
              for _ in {1..60}; do
                if /bin/launchctl print "gui/$UID/org.nix-community.home.sops-nix" 2>/dev/null \
                  | /usr/bin/grep 'last exit code = 0$' >/dev/null; then
                  finickySecretReady=1
                  break
                fi
                /bin/sleep 0.5
              done

              if [[ -n $finickySecretReady ]]; then
                /usr/bin/pkill -x Finicky || true
                for _ in {1..20}; do
                  /usr/bin/pgrep -x Finicky >/dev/null || break
                  /bin/sleep 0.25
                done
                # `open` passes on our PATH, and activation's has no /usr/bin. Finicky
                # needs it to find `open` (to launch browsers) and `defaults`.
                PATH=/usr/bin:/bin:/usr/sbin:/sbin /usr/bin/open -g -a Finicky || warnEcho "Could not reopen Finicky; open it manually"
              else
                warnEcho "Finicky secret was not decrypted; see ~/Library/Logs/SopsNix/stderr"
              fi
            fi
          fi
        '';
    };
  };
}
