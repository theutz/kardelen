{
  den.aspects.tuicr = {
    homeManager = {inputs', ...}: {
      programs.tuicr = {
        enable = true;
        package = inputs'.llm-agents.packages.tuicr;
      };
    };
  };
}
