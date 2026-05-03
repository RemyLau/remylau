# Codex Configuration

This directory stores the portable part of the local Codex setup.

Included:
- `config.toml`
- `rules/default.rules`
- `skills/karpathy-guidelines/`

Intentionally excluded:
- `auth.json`
- `history.jsonl`
- `sessions/`
- `shell_snapshots/`
- `log/`
- `cache/`
- `tmp/` and `.tmp/`
- `state_*.sqlite` and `logs_*.sqlite`
- curated plugin cache under `plugins/cache/`

## Restore

From the dotfiles repo root:

```bash
./scripts/setup-codex.sh
```

That script creates symlinks from `~/.codex` to the tracked files in this repo. It does not overwrite existing auth or runtime-state files.

## First Run On A New Machine

- Install Codex first.
- Run `./scripts/setup-codex.sh`.
- Start Codex and sign in again.
- Re-approve trusted projects as needed.
- Curated plugins will repopulate automatically on first use.

## Provenance

The vendored `karpathy-guidelines` skill is copied from the local Codex install and tracks this upstream source:

- <https://github.com/forrestchang/andrej-karpathy-skills>
