import 'package:sqflite_common_ffi/sqflite_ffi.dart';

const archiveSchemaVersion = 2;
const sessionSortOrder = 'last_activity_at DESC, id';
const eventSortOrder = 'at, source_order, sequence, part, id';

Future<void> createArchiveTables(DatabaseExecutor database) async {
  await database.execute(_createSessions);
  await database.execute(_createEvents);
  await database.execute(_createCursors);
  await database.execute(
    'CREATE INDEX sessions_by_activity ON sessions ($sessionSortOrder)',
  );
  await database.execute(
    'CREATE INDEX sessions_by_provider_id ON sessions (session_id)',
  );
  await database.execute(
    'CREATE INDEX events_by_session ON events (session_key, $eventSortOrder)',
  );
}

// STRICT catches incorrect column types. The text primary key already identifies each row.
const _createSessions = '''
CREATE TABLE sessions (
  id TEXT PRIMARY KEY NOT NULL,
  provider TEXT NOT NULL,
  session_id TEXT NOT NULL,
  models TEXT NOT NULL,
  cwd TEXT,
  git_root TEXT,
  branch TEXT,
  commit_hash TEXT,
  repository TEXT,
  title TEXT,
  started_at TEXT,
  last_activity_at TEXT,
  ended_at TEXT,
  end_reason TEXT,
  cli_version TEXT,
  model_provider TEXT,
  parent_session_id TEXT,
  producer TEXT,
  mode TEXT,
  context_window INTEGER,
  context_tier TEXT,
  lines_added INTEGER,
  lines_removed INTEGER,
  files_modified_count INTEGER,
  transcript_path TEXT,
  last_synced_at TEXT
) STRICT, WITHOUT ROWID

''';

const _createEvents = '''
CREATE TABLE events (
  id TEXT PRIMARY KEY NOT NULL,
  kind TEXT NOT NULL CHECK (kind IN ('message', 'tool', 'usage', 'activity')),
  session_key TEXT,
  source_order TEXT,
  at TEXT,
  model TEXT,
  turn_id TEXT,
  agent_id TEXT,
  sequence INTEGER,
  part INTEGER,
  role TEXT,
  text TEXT,
  message_id TEXT,
  parent_id TEXT,
  phase TEXT,
  finish_reason TEXT,
  call_id TEXT,
  name TEXT,
  item_type TEXT,
  actions TEXT,
  command TEXT,
  paths TEXT,
  outcome TEXT,
  exit_code INTEGER,
  duration_ms ANY,
  requested_at TEXT,
  started_at TEXT,
  completed_at TEXT,
  error_type TEXT,
  error_summary TEXT,
  file_edit_count INTEGER,
  lines_added INTEGER,
  lines_removed INTEGER,
  scope TEXT,
  usage_source TEXT,
  input_tokens INTEGER,
  output_tokens INTEGER,
  total_tokens INTEGER,
  cache_read_tokens INTEGER,
  cache_write_tokens INTEGER,
  reasoning_tokens INTEGER,
  context_window INTEGER,
  response_id TEXT,
  service_tier TEXT,
  model_provider TEXT,
  time_to_first_token_ms ANY,
  billing_multiplier ANY,
  provider_call_id TEXT,
  nano_aiu INTEGER,
  type TEXT,
  reason TEXT,
  permission_mode TEXT,
  cwd TEXT,
  reasoning_effort TEXT,
  sandbox_mode TEXT,
  child_agent_id TEXT,
  parent_tool_call_id TEXT,
  previous_model TEXT,
  context_tier TEXT,
  total_nano_aiu INTEGER,
  total_api_duration_ms INTEGER,
  total_premium_requests ANY,
  agent_name TEXT,
  decision TEXT,
  CHECK (kind != 'message' OR role IS NOT NULL),
  CHECK (kind != 'usage' OR (scope IS NOT NULL AND usage_source IS NOT NULL)),
  CHECK (kind != 'activity' OR type IS NOT NULL)
) STRICT, WITHOUT ROWID

''';

const _createCursors = '''
CREATE TABLE cursors (
  id TEXT PRIMARY KEY NOT NULL,
  byte_offset INTEGER NOT NULL,
  signature TEXT NOT NULL,
  parser_version INTEGER NOT NULL,
  state_id TEXT,
  state_model TEXT,
  state_turn TEXT
) STRICT, WITHOUT ROWID

''';
