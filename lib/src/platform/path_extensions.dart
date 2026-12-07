import 'package:path/path.dart' as p;

extension QualifiedPaths on p.Context {
  /// Windows root-relative paths omit the drive or share that contains them.
  bool isFullyQualified(String value) =>
      isAbsolute(value) && !isRootRelative(value);
}

extension DartExecutableName on String {
  bool get isDartRuntime => const {
    'dart',
    'dartvm',
    'dartaotruntime',
  }.contains(p.basenameWithoutExtension(this).toLowerCase());
}
