# Editors: neovim daily, vim as the fallback.
{ ... }@args:
{
  den.aspects.editor.includes = [
    (import ./_editor/neovim args)
    (import ./_editor/vim.nix args)
  ];
}
