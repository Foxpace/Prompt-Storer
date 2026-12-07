# prompt-storer

<p align="center"><img src="assets/prompt-storer.svg" alt="prompt-storer icon" width="112"></p>

<p align="center">
  <img src="https://img.shields.io/badge/Dart-3.13%2B-0175C2?logo=dart&logoColor=white" alt="Dart 3.13 or later">
  <img src="https://img.shields.io/badge/Storage-SQLCipher-3A6B8C" alt="SQLCipher encrypted storage">
  <img src="https://img.shields.io/badge/Platforms-macOS%20%7C%20Linux%20%7C%20Windows-555555" alt="macOS, Linux, and Windows">
</p>

A Dart CLI that archives Codex CLI, Claude Code, and GitHub Copilot sessions in encrypted SQLite. Export sessions as Markdown or JSONL.

## See it in use

Build, initialize, install capture hooks, then list or view sessions:

```sh
prompt-storer init
prompt-storer install-hooks
prompt-storer list
prompt-storer show 'codex:SESSION_ID'
```

## The idea

prompt-storer saves conversations and selected activity from local transcripts and provider hooks. It stores a compact record in an encrypted SQLite database. It does not access provider accounts or cloud history.

## What it does

- Captures sessions with provider hooks or manual transcript sync.
- Stores prompts, replies, plans, summaries, and compact tool activity in transcript order. Claude Code subagent sessions stay grouped with their parent.
- Includes tool names, times, outcomes, and durations. Shell and file activity may include commands, paths, or change counts.
- Records available session IDs, model, CLI version, project and Git details, and usage. Fields vary by provider.
- Exports Markdown or JSONL, with filters for project, model, provider, and date.
- Drops full tool output, arguments, diffs, attachment files, internal reasoning, and raw provider events. Prompt and reply text is retained.

Only data available in local transcripts and hook inputs can be archived.

## How it is built

Provider adapters and hook handlers feed an encrypted SQLite archive. `sqflite_common_ffi` handles database access; SQLCipher encrypts the database and write-ahead log.

- `bin/prompt-storer.dart` starts the CLI.
- `lib/src/cli/` defines commands and filters.
- `lib/src/capture/` discovers and imports transcripts; `capture/providers/` contains provider adapters.
- `lib/src/archive/` handles storage and exports; `archive/sql/` contains the SQLite schema.
- `lib/src/hooks/` handles hook setup and events. `lib/src/support/` contains shared helpers.
- `lib/src/platform/` resolves desktop paths and protects local files. Hook command renderers and archive key stores keep POSIX shell, PowerShell, and native credential code in separate files.
- `test/` contains archive, capture, and hook tests.

## Build it

Requires Dart 3.13+. Build on macOS, Linux, or Windows.

```sh
dart pub get
dart build cli -o build/cli
```

Run `./build/cli/bundle/bin/prompt-storer init` on macOS or Linux, or `.\build\cli\bundle\bin\prompt-storer.exe init` in PowerShell. Add `bundle/bin` to your `PATH` to use the shorter commands below. Keep `bundle/bin` and `bundle/lib` together so the CLI can load SQLCipher.

The default VS Code build task, **Build prompt-storer bundle**, writes the CLI bundle to `build/cli/bundle`.

## Capture sessions

```sh
prompt-storer install-hooks
prompt-storer doctor
```

The installer adds user hooks and preserves existing entries. Keep the executable with its bundled native library. After moving the bundle or upgrading from a build named `prompt_storer`, rerun `install-hooks` and restart open provider CLIs. In Codex, review and trust the entries in `/hooks`.

Hooks collect session details and start an import in the background.

```sh
prompt-storer install-hooks --provider codex --print
prompt-storer uninstall-hooks
```

The installer respects `CODEX_HOME`, `CLAUDE_CONFIG_DIR`, and `COPILOT_HOME`. Windows hooks use PowerShell. Some older or managed CLI installs may limit hook support.

## Manual backfill and recovery

```sh
prompt-storer sync --backfill
```

`sync` imports local transcripts and can recover late events or interrupted sessions. `--backfill` also includes archived Codex sessions. Select a provider with `--provider codex`, `claude`, or `copilot`; use `--file` to import one transcript. Repeated syncs resume from the last complete line and match related tool calls and responses.

Prompt Storer reads compressed Codex transcripts (`.jsonl.zst`) when the `zstd` executable is on your `PATH`.

## Read and export

Use the provider-prefixed ID shown by `list`.

```sh
prompt-storer show 'codex:SESSION_ID'
prompt-storer export 'codex:SESSION_ID' -o session.md
prompt-storer export --format jsonl --provider copilot --since 2026-12-01 -o copilot.jsonl
prompt-storer export --format jsonl --metadata-only -o activity.jsonl
```

Filter with `--project`, `--model`, `--since`, and `--until` (dates are UTC). JSONL contains versioned session rows followed by event rows. `--metadata-only` omits conversation text and error summaries. File exports use mode `600` on macOS and Linux and grant access to your account and SYSTEM on Windows.

## Encryption and storage

The archive uses SQLCipher on all three platforms. By default, the database and its encryption key are stored here.

| Platform | Default database | Key storage |
| --- | --- | --- |
| macOS | `~/Library/Application Support/prompt-storer/archive.sqlite3` | Keychain |
| Linux | `$XDG_DATA_HOME/prompt-storer/archive.sqlite3`, with `~/.local/share` as the default data directory | Secret Service |
| Windows | `%LOCALAPPDATA%\prompt-storer\archive.sqlite3`, with `%USERPROFILE%\AppData\Local` as the fallback | Credential Manager |

Linux key storage requires `secret-tool` from libsecret and an unlocked Secret Service keyring. On Debian and Ubuntu, install `libsecret-tools`. On a headless machine, set `PROMPT_STORER_KEY` to a base64-encoded 32-byte key. This variable also overrides native key storage on macOS and Windows. For an existing archive, use the same key that encrypted it. Set the variable before launching the provider CLI so hooks inherit it. Hook configuration does not store the key.

When `init` creates a missing database, it generates a fresh key and replaces any key for that path in the OS key store. Copies of the previous database still require their original key. With `PROMPT_STORER_KEY`, `init` uses the supplied key.

This build opens SQLite archives with schema version 2. To start fresh with an older archive on disk, set `PROMPT_STORER_DB` to a new path, run `init`, then run `sync --backfill`.

Set `PROMPT_STORER_DB` to use a different database file. On macOS and Linux, its parent directory must be private, with mode `700`.

```sh
export PROMPT_STORER_DB="$PWD/private-archive/archive.sqlite3"
prompt-storer init
```

```powershell
$env:PROMPT_STORER_DB = Join-Path $PWD 'private-archive\archive.sqlite3'
prompt-storer init
```

## Development

Freezed models are checked in. Regenerate them after changing their definitions.

```sh
dart run build_runner build
dart analyze
dart test
```

Tests use a temporary archive and a test key.

## Archive performance benchmark

```sh
dart build cli -t tool/archive_benchmark.dart -o build/archive-bench
./build/archive-bench/bundle/bin/archive_benchmark light
./build/archive-bench/bundle/bin/archive_benchmark --open-only
```

Choose `light`, `regular`, or `heavy` for one workload. Each simulates 250 workdays of synthetic Codex sessions in a temporary encrypted archive, which is deleted after the run.

Read timings are medians from three fresh processes. Open time includes key lookup and schema checks; query time starts after opening. The benchmark also measures one hook worker and a burst of three, including transcript flush, locking, and import. It checks event counts but sets no speed threshold.

`--open-only` measures one read and memory sample per workload, without hook runs. Run without arguments for all workloads.
