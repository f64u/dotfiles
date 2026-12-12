# What coding agents should know about this shell (their global instructions).
# A module of den.aspects.shell. macOS only: ./agents.md describes its tools.
{ lib, ... }:
{
  homeManager =
    { pkgs, ... }:
    {
      home.file = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
        ".claude/CLAUDE.md".source = ./agents.md;
        ".gemini/GEMINI.md".source = ./agents.md;
      };
    };
}
