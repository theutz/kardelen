{
  den,
  inputs,
  ...
}: {
  imports = [inputs.devshell.flakeModule];

  den.classes.devshell.description = "Default dev shell (numtide/devshell)";

  den.policies.devshell-to-flake-parts = _: [
    (den.lib.policy.route {
      fromClass = "devshell";
      intoClass = "flake-parts";
      path = ["devshells" "default"];
      adaptArgs = {config, ...}: config.allModuleArgs;
    })
  ];

  den.schema.flake-parts.includes = [
    den.policies.devshell-to-flake-parts
    den.aspects.devshell
  ];
}
