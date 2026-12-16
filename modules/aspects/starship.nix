{lib, ...}: {
  den.aspects.starship = {
    homeManager = {
      programs.starship.enable = true;
      programs.starship.settings = {
        add_newline = true;
        env_var = {
          ZMX_SESSION = {
            format = "in [$symbol $env_value]($style)";
            style = "italic purple";
            symbol = "💤";
          };
        };
        format =
          [
            "username"
            "hostname"
            "localip"
            "shlvl"
            "singularity"
            "kubernetes"
            "nats"
            "directory"
            "vcsh"
            "vcs"
            "pijul_channel"
            "docker_context"
            "package"
            "bun"
            "c"
            "cmake"
            "cobol"
            "cpp"
            "daml"
            "dart"
            "deno"
            "dotnet"
            "elixir"
            "elm"
            "erlang"
            "fennel"
            "fortran"
            "gleam"
            "golang"
            "gradle"
            "haskell"
            "haxe"
            "helm"
            "java"
            "julia"
            "kotlin"
            "lua"
            "maven"
            "mojo"
            "nim"
            "nodejs"
            "ocaml"
            "odin"
            "opa"
            "perl"
            "php"
            "pulumi"
            "purescript"
            "python"
            "quarto"
            "raku"
            "rlang"
            "red"
            "ruby"
            "rust"
            "scala"
            "solidity"
            "swift"
            "terraform"
            "typst"
            "vlang"
            "vagrant"
            "xmake"
            "zig"
            "buf"
            "guix_shell"
            "nix_shell"
            "conda"
            "pixi"
            "meson"
            "spack"
            "memory_usage"
            "aws"
            "gcloud"
            "openstack"
            "azure"
            "direnv"
            "env_var"
            "mise"
            "crystal"
            "custom"
            "sudo"
            "cmd_duration"
            "line_break"
            "jobs"
            "battery"
            "time"
            "status"
            "container"
            "netns"
            "os"
            "shell"
            "character"
          ]
          |> map (x: "\$${x}")
          |> lib.concatStrings;

        shell = {
          bash_indicator = "🐑 ";
          disabled = false;
          fish_indicator = "🐟 ";
          nu_indicator = "🦄 ";
          zsh_indicator = "🦓 ";
        };
        vcs = {
          disabled = false;
          order = ["jj" "git"];
        };
      };
    };
  };
}
