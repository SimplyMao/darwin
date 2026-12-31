{
  outputs =
    _:
    let
      mao = import ./.;
    in
    {
      packages.aarch64-darwin = mao.apps;
      darwinConfigurations = mao.machines;
    };
}
