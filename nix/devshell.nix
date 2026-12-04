_: {
  perSystem =
    { config, pkgs, ... }:
    {
      devShells.default = pkgs.mkShellNoCC {
        packages = with pkgs; [
          nodejs_24
          pnpm
          typescript
          oxlint
          oxfmt
          typos-lsp
          gitleaks
          nixd
          config.repo-hooks.runner
        ];
        shellHook = ''
          ${config.repo-hooks.shellHook}
          pnpm install --frozen-lockfile
        '';
      };
    };
}
