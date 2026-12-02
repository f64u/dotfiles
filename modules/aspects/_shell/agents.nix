# What coding agents should know about this shell (their global instructions).
# A module of den.aspects.shell.
{ ... }:
{
  homeManager.home.file = {
    ".claude/CLAUDE.md".source = ./agents.md;
    ".gemini/GEMINI.md".source = ./agents.md;
  };
}
