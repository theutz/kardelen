{den, ...}: {
  den.schema.home = {
    includes = [
      den.batteries.define-user
      den.batteries.self'
      den.batteries.inputs'
    ];
  };
}
