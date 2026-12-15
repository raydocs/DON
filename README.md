# DON

**Local AGPL-3.0 fork of [Donut Browser](https://github.com/zhom/donutbrowser).**  
**Version 0.0.8 — not affiliated with official Donut.**

Open-source anti-detect browser manager (Tauri + Wayfern), customized for personal use:

- All local “Pro” capabilities unlocked (no paid plan required for fingerprint edit / automation)
- Safer fingerprint generation (host DPR + screen bounds, no randomize-on-launch by default)
- Isolated app id and data dir so official Donut installs are untouched
- Private app updates from this fork only; official Donut releases are never installed

See **[FORK.md](./FORK.md)** for the full delta list and license notes.

## Quick start

```bash
pnpm install
pnpm tauri dev      # development
pnpm tauri build    # release installer
```

Private release checks authenticate with `DON_GITHUB_TOKEN`, `GH_TOKEN`,
`GITHUB_TOKEN`, or an existing GitHub CLI login (`gh auth login`). The token is
kept in memory only and must have read access to `raydocs/DON`.

## Rust development

Use `pnpm cargo build --locked` for the backend and `pnpm tauri dev` for the
desktop app. Keep `pnpm test` for the full suite and `pnpm tauri build` for
releases. All four paths use Cargo and require no Subrosa installation.

On Linux x86_64 GNU, you can reproduce the Subrosa compatibility check:

```bash
pnpm sr:trial build --plan
pnpm sr:trial build --fail-fast
pnpm sr:trial test crate:donutbrowser_lib
```

The first run checks the pinned [0.2.0 installer](https://github.com/rebasedinc/subrosa/releases/tag/subrosa-v0.2.0)
with `sha256sum`. The installer uses `curl` and OpenSSH `ssh-keygen` to download
and verify the signed release and checks its revision. Each run checks the cached
binary under `node_modules/.cache` and uses `src-tauri/Cargo.toml` and `Cargo.lock`
with `--locked`. Tests request `--verify-reuse` to rerun cached passes.

The plan alone does not qualify a build. With Rust 1.100.1, `sr` rejects a
write by `tauri::generate_context!` to the build script's `OUT_DIR` (SR5003).
The trial reports failures directly. Use Cargo until builds, source edits,
second-worktree builds and executed tests match Cargo without a slowdown on
the same host and toolchain.

## Data locations

| Platform | Release | Debug |
|----------|---------|-------|
| macOS | `~/Library/Application Support/DON/` | `~/Library/Application Support/DONDev/` |
| Windows | `%LOCALAPPDATA%\DON\` | `%LOCALAPPDATA%\DONDev\` |

Official Donut continues to use `DonutBrowser`, so the two installations do not share profile data.

## License

AGPL-3.0 — same as upstream. Distribute source with binaries; do not rebrand as official Donut.
