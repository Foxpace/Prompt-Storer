import 'dart:io';

import '../platform/desktop_paths.dart';
import '../platform/path_extensions.dart';
import 'source.dart';

class SourcePaths {
  SourcePaths(this.desktop, this.fileAt, this.directoryAt);

  final DesktopPaths desktop;
  final File Function(String) fileAt;
  final Directory Function(String) directoryAt;

  String providerConfigDirectory(Provider provider) {
    final layout = provider.transcriptLayout;
    final override = desktop.environment[layout.configEnvironmentVariable];
    return desktop.absolute(
      override ?? desktop.path.join(desktop.home, layout.configDirectory),
    );
  }

  List<String> transcriptRoots(Provider provider, {bool archived = true}) {
    final configurationDirectory = providerConfigDirectory(provider);
    return [
      for (final root in provider.transcriptLayout.rootNames(
        archived: archived,
      ))
        desktop.path.join(configurationDirectory, root),
    ];
  }

  Source explicitTranscript(Provider provider, String path) {
    final absolutePath = desktop.absolute(path);
    final parentId = provider.transcriptLayout.parentId(
      absolutePath,
      desktop.path,
    );
    return Source(provider, absolutePath, parentId: parentId);
  }

  Future<Source?> findHookTranscript(Provider provider, String? hint) async {
    if (hint == null || !desktop.path.isFullyQualified(hint)) {
      return null;
    }
    try {
      return await _findTranscriptWithinRoots(provider, fileAt(hint));
    } on FileSystemException {
      return null;
    }
  }

  Future<Source?> _findTranscriptWithinRoots(
    Provider provider,
    File hintedFile,
  ) async {
    if (!hintedFile.existsSync()) {
      return null;
    }
    final transcriptPath = await hintedFile.resolveSymbolicLinks();
    for (final rootPath in transcriptRoots(provider)) {
      final resolvedRoot = await directoryAt(rootPath).resolvedPathIfPresent();
      if (resolvedRoot == null) {
        continue;
      }
      // Check the resolved paths so a hook cannot point at a symlink outside the provider roots.
      if (!desktop.path.isWithin(resolvedRoot, transcriptPath)) {
        continue;
      }
      if (provider.transcriptLayout.acceptsTranscript(
        transcriptPath,
        resolvedRoot,
        desktop.path,
      )) {
        return explicitTranscript(provider, transcriptPath);
      }
    }
    return null;
  }

  Stream<Source> discoverTranscripts(
    Provider provider, {
    bool archived = true,
    String? sessionId,
  }) async* {
    for (final rootPath in transcriptRoots(provider, archived: archived)) {
      final resolvedRoot = await directoryAt(rootPath).resolvedPathIfPresent();
      if (resolvedRoot == null) {
        continue;
      }
      yield* _discoverWithinRoot(provider, resolvedRoot, sessionId);
    }
  }

  Stream<Source> _discoverWithinRoot(
    Provider provider,
    String root,
    String? sessionId,
  ) async* {
    final entries = directoryAt(root).list(recursive: true, followLinks: false);
    await for (final entry in entries) {
      final isTranscript =
          entry is File &&
          provider.transcriptLayout.acceptsTranscript(
            entry.path,
            root,
            desktop.path,
          );
      if (!isTranscript) {
        continue;
      }
      if (provider.transcriptLayout.isShadowed(entry.path, _isRegularFile)) {
        continue;
      }
      final source = explicitTranscript(provider, entry.path);
      if (source.matchesSession(sessionId)) {
        yield source;
      }
    }
  }
}

extension _ExistingDirectoryPath on Directory {
  Future<String?> resolvedPathIfPresent() async =>
      existsSync() ? resolveSymbolicLinks() : null;
}

extension _TranscriptSession on Source {
  bool matchesSession(String? sessionId) =>
      sessionId == null || defaultId == sessionId || parentId == sessionId;
}

bool _isRegularFile(String path) =>
    FileSystemEntity.typeSync(path, followLinks: false) ==
    FileSystemEntityType.file;
