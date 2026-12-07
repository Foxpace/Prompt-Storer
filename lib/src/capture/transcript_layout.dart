import 'package:path/path.dart' as p;

abstract class TranscriptLayout {
  const TranscriptLayout(
    this.configEnvironmentVariable,
    this.configDirectory,
    this._liveRoot,
  );

  final String configEnvironmentVariable;
  final String configDirectory;
  final String _liveRoot;

  Iterable<String> rootNames({required bool archived}) => [_liveRoot];

  String defaultId(String path) => p.basenameWithoutExtension(path);
  String? parentId(String path, p.Context context) => null;
  bool get discoverAlongsideHint => false;

  bool isShadowed(String path, bool Function(String) isRegularFile) => false;

  bool acceptsTranscript(String path, String root, p.Context context) {
    final fileName = context.basename(path);
    return fileName.endsWith('.jsonl') && acceptsLocation(path, root, context);
  }

  bool acceptsLocation(String path, String root, p.Context context) => true;
}

class CodexTranscriptLayout extends TranscriptLayout {
  const CodexTranscriptLayout() : super('CODEX_HOME', '.codex', 'sessions');

  static const _compressionSuffix = '.zst';

  static bool isCompressed(String path) => path.endsWith('.jsonl.zst');

  static String plainPath(String path) => isCompressed(path)
      ? path.substring(0, path.length - _compressionSuffix.length)
      : path;

  @override
  bool isShadowed(String path, bool Function(String) isRegularFile) =>
      isCompressed(path) && isRegularFile(plainPath(path));

  @override
  Iterable<String> rootNames({required bool archived}) => [
    ...super.rootNames(archived: archived),
    if (archived) 'archived_sessions',
  ];

  @override
  bool acceptsTranscript(String path, String root, p.Context context) =>
      super.acceptsTranscript(plainPath(path), root, context);

  @override
  bool acceptsLocation(String path, String root, p.Context context) =>
      context.basename(path).startsWith('rollout-');

  @override
  String defaultId(String path) {
    final fileName = super.defaultId(plainPath(path));
    return fileName.codexRolloutId ?? fileName;
  }
}

class ClaudeTranscriptLayout extends TranscriptLayout {
  const ClaudeTranscriptLayout()
    : super('CLAUDE_CONFIG_DIR', '.claude', 'projects');

  // A hint normally points at the parent transcript. Its subagents live beside it.
  @override
  bool get discoverAlongsideHint => true;

  @override
  String? parentId(String path, p.Context context) {
    // Claude stores child transcripts under <parent session>/subagents/.
    final pathComponents = context.split(path);
    final subagentsIndex = pathComponents.lastIndexWhere(
      (component) => context.equals(component, 'subagents'),
    );
    if (subagentsIndex <= 0) {
      return null;
    }
    return pathComponents[subagentsIndex - 1];
  }
}

class CopilotTranscriptLayout extends TranscriptLayout {
  const CopilotTranscriptLayout()
    : super('COPILOT_HOME', '.copilot', 'session-state');

  @override
  bool acceptsLocation(String path, String root, p.Context context) {
    // Copilot also wrote flat session files at the root before per-session directories.
    final isSessionFile = context.basename(path) == 'events.jsonl';
    return isSessionFile || context.equals(context.dirname(path), root);
  }

  @override
  String defaultId(String path) {
    final fileName = super.defaultId(path);
    if (fileName == 'events') {
      return p.basename(p.dirname(path));
    }
    return fileName;
  }
}

extension _CodexRolloutName on String {
  // A Codex rollout ends with its session UUID after the timestamp prefix.
  String? get codexRolloutId =>
      RegExp(r'[\da-fA-F]{8}(?:-[\da-fA-F]{4}){3}-[\da-fA-F]{12}$')
          .stringMatch(this);
}
