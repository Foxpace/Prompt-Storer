part of 'desktop_paths.dart';

abstract class DesktopPathStrategy {
  const DesktopPathStrategy(this.platform);

  factory DesktopPathStrategy.forPlatform(DesktopPlatform platform) =>
      switch (platform) {
        DesktopPlatform.macOS => const _MacPaths(),
        DesktopPlatform.linux => const _LinuxPaths(),
        DesktopPlatform.windows => const _WindowsPaths(),
      };

  final DesktopPlatform platform;
  p.Style get style;

  String home(DesktopPaths desktop);
  String archiveBase(DesktopPaths desktop);
}

abstract class _PosixPaths extends DesktopPathStrategy {
  const _PosixPaths(super.platform);

  @override
  p.Style get style => p.Style.posix;

  @override
  String home(DesktopPaths desktop) =>
      desktop._absoluteVariable('HOME') ??
      (throw const UserException('Set HOME to your home directory.'));
}

class _MacPaths extends _PosixPaths {
  const _MacPaths() : super(DesktopPlatform.macOS);

  @override
  String archiveBase(DesktopPaths desktop) =>
      desktop.path.join(desktop.home, 'Library', 'Application Support');
}

class _LinuxPaths extends _PosixPaths {
  const _LinuxPaths() : super(DesktopPlatform.linux);

  @override
  String archiveBase(DesktopPaths desktop) =>
      desktop._absoluteVariable('XDG_DATA_HOME') ??
      desktop.path.join(desktop.home, '.local', 'share');
}

class _WindowsPaths extends DesktopPathStrategy {
  const _WindowsPaths() : super(DesktopPlatform.windows);

  @override
  p.Style get style => p.Style.windows;

  @override
  String home(DesktopPaths desktop) {
    final userProfile = desktop._absoluteVariable('USERPROFILE');
    if (userProfile != null) {
      return userProfile;
    }

    final homeFromDrive = _homeFromDrive(desktop);
    if (homeFromDrive != null) {
      return homeFromDrive;
    }
    throw const UserException('Set USERPROFILE to your home directory.');
  }

  String? _homeFromDrive(DesktopPaths desktop) {
    final drive = desktop.environment['HOMEDRIVE'];
    final homePath = desktop.environment['HOMEPATH'];
    if (drive == null || homePath == null) {
      return null;
    }
    return desktop._fullyQualified('$drive$homePath');
  }

  @override
  String archiveBase(DesktopPaths desktop) =>
      desktop._absoluteVariable('LOCALAPPDATA') ??
      desktop.path.join(desktop.home, 'AppData', 'Local');
}
