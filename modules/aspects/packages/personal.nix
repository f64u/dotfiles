# Personal-machine development: languages, provers and typesetting;
# macbook-pro only.
{
  den.aspects.packages-personal.provides.to-users.homeManager =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        # OCaml. Projects load their switch with `eval "$(opam env)"` in .envrc.
        opam
        elan # Lean
        smlnj
        millet # SML language server
        z3 # SMT solver
        rlwrap # line editing for the REPLs below

        # Not `texliveFull` (6.4 GiB). For a missing .sty, add that package:
        #   (texliveMedium.withPackages (ps: [ ps.tikz-cd ps.mathpartir ]))
        texliveMedium
        texlab # latex
        typst
        tinymist # typst
      ];

      programs.zsh.shellAliases = {
        idris2 = "rlwrap idris2";
        sml = "rlwrap sml";
      };
    };
}
