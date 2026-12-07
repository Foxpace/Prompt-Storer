import 'dart:io';

import '../support/user_exception.dart';

enum DesktopPlatform {
  macOS,
  linux,
  windows;

  static final current = switch (Platform.operatingSystem) {
    'macos' => macOS,
    'linux' => linux,
    'windows' => windows,
    _ => throw const UserException(
      'Use prompt-storer on macOS, Linux, or Windows.',
    ),
  };
}
