{ inputs, ... }:
{
  imports = [
    inputs.treefmt-nix.flakeModule
  ];

  perSystem =
    { ... }:
    {
      treefmt = {
        projectRootFile = "flake.nix";

        programs = {
          nixfmt.enable = true;
          mdformat.enable = true;
          shfmt.enable = true;
          shellcheck.enable = true;
          actionlint.enable = true;
          zizmor.enable = true;
        };

        settings.formatter = {
          shfmt.options = [
            "-i=2"
            "--space-redirects"
            "--binary-next-line"
            "--case-indent"
          ];
        };
      };
    };
}
