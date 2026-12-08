top@{ ... }:
{
  flake.modules.homeManager.dev =
    {
      inputs,
      pkgs,
      ...
    }:
    let
      ghConfig = top.config.flake.meta.users.taiy.github;
    in
    {
      programs.gh = {
        enable = true;

        extensions = [
          # TODO: nixpkgs 26.05 に gh-actions-lock が無い
          # pkgs.gh-actions-lock
          inputs.nixpkgs-gh-actions-lock-v0_5_1.legacyPackages.${pkgs.stdenv.hostPlatform.system}.gh-actions-lock
        ];

        hosts = {
          "github.com" = {
            users.${ghConfig.username} = null;
            user = ghConfig.username;
          };
        };
      };
    };
}
