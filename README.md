<p align="center">
  <img src="assets/prompt-storer.svg" alt="prompt-storer icon" width="140">
</p>

<h1 align="center">prompt-storer</h1>

<p align="center">
  Archive local Codex CLI, Claude Code, and GitHub Copilot sessions in encrypted SQLite.
</p>

<p align="center">
  <img src="assets/badge-dart.svg" alt="Dart 3.13 or later">
  <img src="assets/badge-storage.svg" alt="SQLCipher encrypted storage">
  <img src="assets/badge-platforms.svg" alt="macOS, Linux, and Windows">
</p>

## See it in use

Build with Dart 3.13 or later.

```sh
dart pub get
dart build cli -o build/cli
```

Add `build/cli/bundle/bin` to your PATH. Keep it alongside `bundle/lib` so the CLI can load SQLCipher. On Windows, the executable is `prompt-storer.exe`.

```sh
prompt-storer init
prompt-storer install-hooks
prompt-storer sync --backfill
prompt-storer list
```

The installer preserves existing hooks. In Codex, review and trust the new entries in `/hooks`. Restart open provider CLIs after installation. If you move the bundle, rerun `install-hooks`. Run `prompt-storer doctor` to check the archive and hook setup.

## The idea

You remember the fix, but was it in a Codex session or a Claude Code conversation? Keep a local copy of each session as you work. When you need the details, you can filter a single list by project or date and read the prompts, replies, and tool activity together.

## Capture and backfill

The archive stores prompts, replies, plans, summaries, and selected tool activity from local transcripts and hooks. It keeps Claude Code subagent activity with its parent and omits full tool output, diffs, attachments, and internal reasoning.

```sh
prompt-storer install-hooks --provider codex --print
prompt-storer sync --backfill --provider codex
prompt-storer sync --provider codex --file path/to/rollout.jsonl
prompt-storer uninstall-hooks
```

Use `--provider` to limit a command to `codex`, `claude`, or `copilot`. Provider config overrides are `CODEX_HOME`, `CLAUDE_CONFIG_DIR`, and `COPILOT_HOME`.

Sync picks up where it left off. `--backfill` includes archived Codex sessions, and compressed Codex transcripts require `zstd` on your PATH.

## Read and export

Use the provider-prefixed ID from `list`.

```sh
prompt-storer show 'codex:SESSION_ID'
prompt-storer export 'codex:SESSION_ID' -o session.md
prompt-storer export --format jsonl --metadata-only -o activity.jsonl
```

Filter `list` and `export` with `--provider`, `--project`, `--model`, `--since`, or `--until`. Dates are UTC. Markdown and JSONL exports are plaintext. `--metadata-only` omits conversation text and error summaries.

## Storage and keys

SQLCipher encrypts the database and write-ahead log.

| Platform | Default archive location | Key store |
| --- | --- | --- |
| macOS | `~/Library/Application Support/prompt-storer/archive.sqlite3` | Keychain |
| Linux | `$XDG_DATA_HOME/prompt-storer/archive.sqlite3` (defaults to `~/.local/share`) | Secret Service |
| Windows | `%LOCALAPPDATA%\prompt-storer\archive.sqlite3` (falls back to `%USERPROFILE%\AppData\Local`) | Credential Manager |

Linux requires `secret-tool` (`libsecret-tools` on Debian or Ubuntu) and an unlocked keyring. To supply your own key, set `PROMPT_STORER_KEY` to 32 bytes encoded as base64 before launching the CLI or provider. This setting overrides the OS key store.

Set `PROMPT_STORER_DB` to use a custom path. On macOS and Linux, the parent directory must be private (mode `700`). An archive requires its original key. When `init` creates a missing database, it replaces any OS-stored key for that path. Keep the original key separately if you need to restore a backup.

This build opens schema version 2. To start fresh with an older archive on disk, set `PROMPT_STORER_DB` to a new path, run `init`, then run `sync --backfill`.

## Development

Regenerate checked-in Freezed models after changing their definitions.

```sh
dart run build_runner build
dart analyze
dart test
```

Run the benchmark against a temporary encrypted archive with synthetic Codex sessions.

```sh
dart build cli -t tool/archive_benchmark.dart -o build/archive-bench
./build/archive-bench/bundle/bin/archive_benchmark light
```

Choose `light`, `regular`, or `heavy`. Pass `--open-only` to measure archive open and read costs without running hooks.

## License

[MIT](LICENSE)
