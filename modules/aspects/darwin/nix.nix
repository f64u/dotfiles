# The nix daemon on darwin. GC policy is in modules/defaults.nix.
{ inputs, ... }:
{
  den.aspects.darwin-nix.darwin =
    { pkgs, ... }:
    {
      imports = [ inputs.nix-index-database.darwinModules.nix-index ];

      # Must be `inputs.self`: nix-darwin has no top-level `rev`.
      system.configurationRevision = inputs.self.rev or inputs.self.dirtyRev or null;

      nix.package = pkgs.nixVersions.stable;

      # Both use nix-index-database's prebuilt index.
      programs.nix-index.enable = true;
      programs.nix-index-database.comma.enable = true;
    };
}
