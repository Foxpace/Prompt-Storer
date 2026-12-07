import 'dart:convert';
import 'dart:typed_data';

import 'package:path/path.dart' as p;

extension PowerShellText on String {
  String get powerShellExecutable => p.windows.join(
    this,
    'System32',
    'WindowsPowerShell',
    'v1.0',
    'powershell.exe',
  );

  /// Quote paths as literal PowerShell strings, including typographic quotes.
  String get powerShellLiteral =>
      "'${replaceAllMapped(RegExp("['‘’‚‛]"), (match) => '${match[0]}${match[0]}')}'";

  /// Pass script text as UTF-16LE so Windows PowerShell receives it intact.
  List<String> get powerShellArguments {
    final bytes = ByteData(length * 2);
    for (var index = 0; index < length; index++) {
      bytes.setUint16(index * 2, codeUnitAt(index), Endian.little);
    }
    return [
      '-NoLogo',
      '-NoProfile',
      '-NonInteractive',
      '-EncodedCommand',
      base64Encode(bytes.buffer.asUint8List()),
    ];
  }
}
