{
  ...
}:
{
  perSystem =
    {
      self',
      ...
    }:
    {
      toolchains.general = [
        {
          packages = [
            self'.packages.bootstrap
            self'.packages.generate-changelog
            self'.packages.treefmt
          ];
        }
      ];
    };
}
