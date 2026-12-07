import 'dart:convert';

import 'package:path/path.dart' as p;

import '../archive/event_records.dart';
import '../support/records.dart';

const _allowedSubcommands = {
  'dart': {'analyze', 'test', 'format', 'pub', 'run', 'compile'},
  'flutter': {'analyze', 'test', 'pub', 'run', 'build'},
  'fvm': {
    'install',
    'use',
    'remove',
    'list',
    'releases',
    'global',
    'cleanup',
    'config',
    'doctor',
    'flutter',
    'dart',
    'spawn',
    'exec',
  },
  'git': {
    'status',
    'diff',
    'log',
    'show',
    'add',
    'commit',
    'fetch',
    'pull',
    'push',
    'branch',
    'checkout',
    'switch',
    'merge',
    'rebase',
    'worktree',
    'rev-parse',
  },
  'docker': {'build', 'compose', 'run', 'ps'},

  // JavaScript and TypeScript
  'npm': {
    'install',
    'test',
    'run',
    'ci',
    'build',
    'uninstall',
    'update',
    'exec',
  },
  'pnpm': {
    'install',
    'test',
    'run',
    'build',
    'add',
    'remove',
    'update',
    'exec',
    'dlx',
  },
  'yarn': {'install', 'add', 'remove', 'up', 'run', 'dlx', 'dedupe'},
  'bun': {'install', 'add', 'remove', 'update', 'run', 'test', 'build', 'ci'},
  'deno': {'run', 'test', 'fmt', 'lint', 'check', 'add', 'install', 'remove'},

  // Python
  'pip': _pipSubcommands,
  'pip3': _pipSubcommands,
  'pipx': {'install', 'uninstall', 'upgrade', 'run', 'runpip', 'list'},
  'uv': {
    'init',
    'add',
    'remove',
    'sync',
    'lock',
    'run',
    'build',
    'pip',
    'venv',
  },
  'poetry': {
    'install',
    'add',
    'remove',
    'update',
    'lock',
    'run',
    'build',
    'sync',
  },
  'conda': {'create', 'install', 'remove', 'update', 'list', 'run', 'env'},

  // JVM build tools and their wrappers
  'gradle': _gradleTasks,
  'gradlew': _gradleTasks,
  'gradlew.bat': _gradleTasks,
  'mvn': _mavenPhases,
  'mvnw': _mavenPhases,
  'mvnw.cmd': _mavenPhases,

  'dotnet': {'build', 'test', 'run', 'restore', 'pack', 'publish', 'add'},
  'swift': {'build', 'run', 'test', 'package'},
  'zig': {'build', 'run', 'test', 'fmt', 'build-exe', 'build-lib'},
  'cargo': {
    'build',
    'test',
    'check',
    'fmt',
    'clippy',
    'run',
    'add',
    'remove',
    'update',
    'fetch',
    'install',
    'uninstall',
  },
  'go': {'build', 'test', 'run', 'fmt', 'vet', 'mod', 'work', 'get', 'install'},
  'mix': {
    'compile',
    'test',
    'run',
    'format',
    'deps.get',
    'deps.update',
    'release',
  },
  'gem': {'install', 'uninstall', 'update', 'build', 'list'},
  'bundle': {'install', 'update', 'exec', 'check', 'lock', 'add', 'remove'},
  'composer': {
    'install',
    'update',
    'require',
    'remove',
    'validate',
    'dump-autoload',
  },

  // System package managers
  'brew': {'install', 'uninstall', 'update', 'upgrade', 'list', 'bundle'},
  'apt': {..._aptSubcommands, 'list', 'search', 'show'},
  'apt-get': _aptSubcommands,
  'dnf': {'install', 'remove', 'upgrade', 'list', 'search', 'makecache'},
  'winget': {'install', 'uninstall', 'upgrade', 'list', 'search', 'show'},
  'nix': {'build', 'develop', 'flake', 'fmt', 'profile', 'run', 'search'},
};

const _pipSubcommands = {
  'install',
  'uninstall',
  'list',
  'show',
  'freeze',
  'check',
  'download',
  'wheel',
};
const _gradleTasks = {
  'assemble',
  'build',
  'check',
  'clean',
  'dependencies',
  'publish',
  'test',
};
const _mavenPhases = {
  'clean',
  'compile',
  'test',
  'package',
  'verify',
  'install',
  'deploy',
};
const _aptSubcommands = {
  'update',
  'install',
  'remove',
  'purge',
  'upgrade',
  'autoremove',
};

extension TranscriptValues on Object? {
  /// Only retain executable names and reviewed subcommands from shell commands.
  String? get commandLabel => switch (this) {
    final List<Object?> arguments =>
      arguments.whereType<String>().toList().commandLabel,
    final String command when command.isNotEmpty =>
      command.singleLineCommandLabel,
    _ => null,
  };

  String? get conversationText {
    if (this case final String text) {
      return text.nonEmptyString;
    }
    final parts = listOrEmpty
        .map((block) => block.objectOrEmpty.conversationPart)
        .nonNulls;
    return parts.isEmpty ? null : parts.join('\n');
  }

  Json get toolArgumentFields {
    // Limit embedded JSON decoding because arguments can contain full file bodies.
    final value = this;
    final isSmallJsonObject =
        value is String && value.length < 65536 && value.startsWith('{');
    if (!isSmallJsonObject) {
      return value.objectOrEmpty;
    }
    try {
      return JsonValue(jsonDecode(value)).objectOrEmpty;
    } on FormatException {
      return {};
    }
  }
}

extension _ShellArguments on List<String> {
  String? get commandLabel {
    if (isEmpty) {
      return null;
    }
    final executable = first.executableName;
    final firstArgument = length > 1 ? this[1] : '';
    // Providers sometimes wrap a command in a shell's inline script flag.
    final containsInlineScript =
        length >= 3 && executable.acceptsInlineScript(firstArgument);
    if (containsInlineScript) {
      return this[2].singleLineCommandLabel;
    }
    return _commandWithSubcommand(executable, firstArgument);
  }
}

extension _InlineScriptOption on String? {
  bool acceptsInlineScript(String option) => switch (this) {
    'sh' ||
    'bash' ||
    'zsh' ||
    'fish' ||
    'dash' ||
    'ksh' => const {'-c', '-lc', '-ic'}.contains(option),
    'powershell' ||
    'pwsh' => const {'-c', '-command'}.contains(option.toLowerCase()),
    'cmd' => option.toLowerCase() == '/c',
    _ => false,
  };
}

String _commandWithSubcommand(String? name, String subcommand) {
  if (name == null) {
    return 'shell command';
  }
  final allowed = _allowedSubcommands[name]?.contains(subcommand) ?? false;
  return allowed ? '$name $subcommand' : name;
}

extension _ShellCommandText on String {
  String? get singleLineCommandLabel {
    if (isEmpty) {
      return null;
    }
    final firstLine = split(RegExp(r'\r?\n')).first;
    final command = _leadingCommand.firstMatch(firstLine.trim());
    final executable = command?[1] ?? command?[2] ?? command?[3] ?? '';
    return _commandWithSubcommand(executable.executableName, command?[4] ?? '');
  }

  String? get executableName {
    final cleaned = replaceAll(RegExp(r"""^["']|["']$"""), '');
    final isAssignmentOrFlag = cleaned.contains('=') || cleaned.startsWith('-');
    if (isAssignmentOrFlag) {
      return null;
    }
    final basename = cleaned.shellExecutableBasename;
    final name = basename.withoutWindowsExecutableSuffix;
    return _safeExecutableName.hasMatch(name) ? name : null;
  }

  String get shellExecutableBasename {
    final isWindowsPath =
        p.windows.isAbsolute(this) && !p.windows.isRootRelative(this);
    if (isWindowsPath) {
      return p.windows.basename(this);
    }
    return p.basename(this);
  }

  String get withoutWindowsExecutableSuffix {
    if (toLowerCase().endsWith('.exe')) {
      return p.basenameWithoutExtension(this).toLowerCase();
    }
    return this;
  }
}

// Read only the first two shell words. A quoted executable can contain spaces.
final _leadingCommand = RegExp(
  r'''^(?:"([^"]+)"|'([^']+)'|(\S+))(?:\s+(\S+))?''',
);
final _safeExecutableName = RegExp(r'^[A-Za-z0-9_][A-Za-z0-9_.+-]{0,63}$');

extension TranscriptFields on Json {
  List<String> get filePaths => {
    for (final fieldName in const [
      'file_path',
      'filePath',
      'path',
      'paths',
      'targetPath',
      'target_file',
    ])
      ...this[fieldName].pathCandidates
          .map((path) => path.shortLine(1024))
          .nonNulls,
  }.toList();

  String? get conversationPart => switch (this['type']) {
    'text' ||
    'Text' ||
    'input_text' ||
    'output_text' => this['text'].nonEmptyString,
    'image' ||
    'input_image' ||
    'document' ||
    'input_file' => (this['title'] ?? this['filename']).attachmentPlaceholder,
    _ => null,
  };
}

extension _TranscriptFieldValue on Object? {
  // Cap the number of paths expanded from a single provider argument.
  Iterable<Object?> get pathCandidates => switch (this) {
    final List<Object?> paths => paths.take(100),
    _ => [this],
  };

  String get attachmentPlaceholder {
    final label = shortLine(160);
    return label == null ? '[Attachment]' : '[Attachment: $label]';
  }
}

extension ProviderToolFields on ToolEvent {
  ToolEvent withArguments(Object? rawArguments) {
    final arguments = rawArguments.toolArgumentFields;
    final paths = arguments.filePaths;
    return copyWith(
      command: (arguments['command'] ?? arguments['cmd']).commandLabel,
      paths: paths.isEmpty ? null : paths,
    );
  }

  /// Summarizes an apply_patch input using only filenames and line counts.
  ToolEvent withPatchSummary(Object? input) {
    if (input is! String) {
      return this;
    }
    final (:paths, :addedLines, :removedLines) = input.patchSummary;
    if (paths.isEmpty) {
      return this;
    }
    return copyWith(
      paths: paths,
      linesAdded: addedLines,
      linesRemoved: removedLines,
    );
  }
}

extension _PatchSummary on String {
  ({List<String> paths, int addedLines, int removedLines}) get patchSummary {
    final paths = <String>{};
    var addedLines = 0;
    var removedLines = 0;
    for (final match in _nonEmptyPatchLine.allMatches(this)) {
      final patchLine = match[1]!;
      switch (patchLine[0]) {
        case '+':
          addedLines++;
        case '-':
          removedLines++;
        case '*' when paths.length < 100:
          paths.addAll(patchLine.patchPath);
      }
    }
    return (
      paths: paths.toList(),
      addedLines: addedLines,
      removedLines: removedLines,
    );
  }

  Iterable<String> get patchPath sync* {
    final path = _patchHeader.firstMatch(this)?[1];
    if (path != null && path.length <= 1024) {
      yield path;
    }
  }
}

// Codex apply_patch headers identify changed paths independently of diff contents.
final _patchHeader = RegExp(
  r'^\*\*\* (?:Add|Update|Delete|Move to) (?:File: )?(.*)$',
);
final _nonEmptyPatchLine = RegExp(r'^([^\r\n]+)', multiLine: true);

extension ProviderUsageFields on UsageEvent {
  UsageEvent withTokenCounts(Object? providerUsage) {
    final usage = providerUsage.objectOrEmpty;
    final promptDetails = usage['prompt_tokens_details'].objectOrEmpty;
    final completionDetails = usage['completion_tokens_details'].objectOrEmpty;
    final inputTokens =
        usage['input_tokens'] ?? usage['inputTokens'] ?? usage['prompt_tokens'];
    final outputTokens =
        usage['output_tokens'] ??
        usage['outputTokens'] ??
        usage['completion_tokens'];
    final reasoningTokens =
        usage['reasoning_output_tokens'] ??
        usage['reasoningTokens'] ??
        completionDetails['reasoning_tokens'];
    return copyWith(
      inputTokens: inputTokens.intOrNull,
      outputTokens: outputTokens.intOrNull,
      totalTokens: (usage['total_tokens'] ?? usage['totalTokens']).intOrNull,
      cacheReadTokens: _readCacheTokens(usage, promptDetails),
      cacheWriteTokens: _writeCacheTokens(usage, promptDetails),
      reasoningTokens: reasoningTokens.intOrNull,
    );
  }

  int? _readCacheTokens(Json usage, Json promptDetails) =>
      (usage['cached_input_tokens'] ??
              usage['cache_read_input_tokens'] ??
              usage['cacheReadTokens'] ??
              promptDetails['cached_tokens'])
          .intOrNull;

  int? _writeCacheTokens(Json usage, Json promptDetails) =>
      (usage['cache_write_input_tokens'] ??
              usage['cache_creation_input_tokens'] ??
              usage['cacheWriteTokens'] ??
              promptDetails['cache_creation_tokens'])
          .intOrNull;
}

extension RepositoryProjection on Json {
  Json toRepositoryFields() => {
    'cwd': this['cwd'].shortLine(2048),
    'gitRoot': (this['gitRoot'] ?? this['git_root']).shortLine(2048),
    'branch': (this['branch'] ?? this['gitBranch']).shortLine(),
    'commit': (this['commit'] ?? this['headCommit'] ?? this['commit_hash'])
        .shortLine(),
    'repository': (this['repository'] ?? this['repository_url']).shortLine(
      1024,
    ),
  }.removeNullValues();
}
