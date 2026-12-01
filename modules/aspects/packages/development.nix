# Language servers, formatters and build tools that editors and shells
# expect on PATH. Large SDKs are in packages-heavy.
{
  den.aspects.packages-development.homeManager =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        # Language servers and tools
        bash-language-server
        clang-tools # clangd
        nixd
        nixfmt
        lua-language-server
        taplo # toml

        # CLIs and toolchains
        awscli2
        gh
        lua5_1
        lua51Packages.luarocks

        # Build tools
        autoconf
        cmake
        pkg-config
        tree-sitter
        just
      ];
    };
}
