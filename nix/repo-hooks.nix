{ lib, ... }:
{
  perSystem =
    { config, pkgs, ... }:
    let
      treefmt = lib.getExe config.treefmt.build.wrapper;
    in
    {
      repo-hooks.settings.hooks.pre-commit = {
        fix = true;
        stash = "git";
        steps = {
          treefmt = {
            glob = "**/*";
            check = "${treefmt} --fail-on-change --no-cache {{files}}";
            fix = "${treefmt} {{files}}";
          };
          gitleaks = {
            glob = "**/*";
            depends = [ "treefmt" ];
            check = "${lib.getExe pkgs.gitleaks} git --pre-commit --redact --staged --verbose";
          };
        };
      };
    };
}
