# Sponsor

Automated GitHub sponsor showcase using SponsorKit. Fetches sponsor data and generates SVG/PNG visualisations.

## Tech Stack

- **Runtime**: Node.js
- **Package Manager**: pnpm
- **Language**: TypeScript (strict mode, bundler resolution)
- **Main Library**: SponsorKit
- **Linting**: oxlint (strict, type-aware)
- **Formatting**: oxfmt (tabs, semicolons, single quotes)
- **Type Checking**: tsc (TypeScript 7, Go-native)
- **Build System**: Nix Flakes with flake-parts

## Development Commands

```bash
nix develop                  # Enter dev shell
pnpm run update               # Generate sponsor visualisations
pnpm run typecheck            # Type check with tsc
pnpm run lint                 # Lint with oxlint
pnpm run format               # Format with oxfmt
pnpm run format:check         # Check formatting
nix flake check               # Run all Nix checks (treefmt, repo-hooks, typos, gitleaks)
nix run                       # Run the default app (install deps + update sponsors)
```

Git hooks (treefmt, gitleaks) are set up by `nix develop` and run through hk as config-based hooks, which need Git 2.54 or later. This applies to whichever Git makes the commit, including one bundled with an editor; older Git skips the hooks silently, and `nix develop` warns when the `git` on `PATH` is too old. `nix flake check` in CI still runs treefmt and gitleaks.

## Project Structure

```
.
├── flake.nix                 # Nix flake entry point (inputs + imports)
├── nix/
│   ├── treefmt.nix           # Formatter config (nixfmt, deadnix, statix, oxfmt)
│   ├── repo-hooks.nix        # Git hooks run by hk (treefmt, gitleaks)
│   ├── checks.nix            # Flake checks (typos, gitleaks)
│   ├── devshell.nix          # Dev shell packages
│   └── apps.nix              # Default app (sponsor generation)
├── sponsor.config.ts         # SponsorKit configuration (tiers, rendering)
├── sponsors.svg/png          # Generated sponsor visualisations
└── sponsors.json             # Exported sponsor data
```

## CI/CD

- **Sponsor Update**: Daily cron job runs `nix run` and commits changes
- **Lint**: Runs `nix flake check` on push and PRs
- **Monthly Tag**: Creates YYYYMM release tags on the 1st of each month

## Code Style

- Use `import type` for type-only imports
- No `console.log` (enforced by oxlint)
- Strict TypeScript: no `any`, no floating promises
- UK English spelling in text content
- All code-related output (commits, comments, docs, PRs) in English
