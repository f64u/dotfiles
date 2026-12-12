# The `ubuntu` user aspect: the EC2 server's standalone home (`ubuntu@ec2`).
# The terminal tools of `fadyadal`, without the GUI.
{ den, ... }:
{
  den.aspects.ubuntu = {
    includes = [
      den.aspects.packages-base
      den.aspects.packages-development

      den.aspects.shell
      den.aspects.editor
      den.aspects.ssh
      den.aspects.vcs
    ];

    homeManager =
      { config, pkgs, ... }:
      {
        imports = [ ./_ssh/agent.nix ];

        targets.genericLinux.enable = true;

        home.packages = [ pkgs.gcc ];

        # Caches and build output on the instance store (see ./hosts/ec2.nix):
        # large, and fine to lose on a stop.
        xdg = {
          enable = true;
          cacheHome = "/scratch/cache";
        };
        home.sessionVariables.CARGO_TARGET_DIR = "/scratch/cargo-target";

        nix = {
          package = pkgs.nix;
          settings.experimental-features = [
            "nix-command"
            "flakes"
          ];
        };

        # The Mac's agent, forwarded by ssh (ForwardAgent). Each login gets a
        # new socket, so ~/.ssh/rc links it to a fixed path.
        sshAgent.socket = "${config.home.homeDirectory}/.ssh/agent.sock";
        home.file.".ssh/rc".text = ''
          if [ -S "$SSH_AUTH_SOCK" ]; then
            ln -sf "$SSH_AUTH_SOCK" ~/.ssh/agent.sock
          fi
        '';
      };
  };
}
