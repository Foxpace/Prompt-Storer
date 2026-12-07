import 'dart:io';

import 'package:path/path.dart' as p;

import '../support/user_exception.dart';
import 'desktop_platform.dart';
import 'path_extensions.dart';

part 'desktop_path_strategy.dart';

class DesktopPaths {
  DesktopPaths(this._strategy, this.environment, {String? current})
    : path = p.Context(style: _strategy.style, current: current ?? p.current);

  factory DesktopPaths.forPlatform(
    DesktopPlatform platform,
    Map<String, String> environment, {
    String? current,
  }) => DesktopPaths(
    DesktopPathStrategy.forPlatform(platform),
    environment,
    current: current,
  );

  factory DesktopPaths.local({Map<String, String>? environment}) =>
      DesktopPaths.forPlatform(
        DesktopPlatform.current,
        environment ?? Platform.environment,
      );

  final DesktopPathStrategy _strategy;
  final Map<String, String> environment;
  final p.Context path;

  DesktopPlatform get platform => _strategy.platform;
  String get home => _strategy.home(this);
  String get archiveDirectory =>
      path.join(_strategy.archiveBase(this), 'prompt-storer');

  String absolute(String value) => path.normalize(path.absolute(value));

  String archiveFile(String defaultFileName) {
    final value = environment['PROMPT_STORER_DB'];
    if (value == null) {
      return absolute(path.join(archiveDirectory, defaultFileName));
    }
    if (!path.namesFile(value)) {
      throw const UserException(
        'PROMPT_STORER_DB must point to a database file.',
      );
    }
    return absolute(value);
  }

  String? _absoluteVariable(String name) => _fullyQualified(environment[name]);

  String? _fullyQualified(String? value) {
    if (value == null || !path.isFullyQualified(value)) {
      return null;
    }
    return value;
  }
}

extension _DatabasePath on p.Context {
  bool namesFile(String value) {
    final usesTrailingSeparator =
        value.endsWith('/') || value.endsWith(separator);
    final fileName = basename(value);
    final namesDirectory =
        fileName == '.' || fileName == '..' || value == rootPrefix(value);
    return value.trim().isNotEmpty && !usesTrailingSeparator && !namesDirectory;
  }
}
