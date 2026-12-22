{
  den.aspects.dotnet = {
    homeManager = {pkgs, ...}: let
      sdk = pkgs.dotnet-sdk_11;
    in {
      home.packages = [sdk];

      # Apphosts (built apps, `dotnet tool` shims) look for the runtime in
      # DOTNET_ROOT, else /usr/local/share/dotnet, which Nix doesn't use.
      home.sessionVariables.DOTNET_ROOT = "${sdk}/share/dotnet";
    };
  };
}
