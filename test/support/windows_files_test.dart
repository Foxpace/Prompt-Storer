import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:prompt_storer/src/platform/desktop_files.dart';
import 'package:prompt_storer/src/platform/desktop_paths.dart';
import 'package:prompt_storer/src/platform/windows/powershell.dart';
import 'package:test/test.dart';

void main() {
  test('Given a Windows staging directory, when the writer starts, then the empty directory already has a private ACL', () async {
    // Given
    final root = await _testRoot();
    final files = DesktopFiles.forPlatform(DesktopPaths.local());

    // When
    final acl = await files.withPrivateTempDirectory(root, 'staging-', (
      staging,
    ) async {
      expect(await staging.list().isEmpty, isTrue);
      return _readAcl(staging.path);
    });

    // Then
    _expectPrivateAcl(acl);
  }, skip: !Platform.isWindows);

  for (final (scenario, exists) in _targetScenarios) {
    test(
      'Given $scenario, when a Windows configuration is published, then the published file has a private ACL',
      () async {
        // Given
        final root = await _testRoot();
        final target = File(p.join(root.path, "user's [hooks].json"));
        final files = DesktopFiles.forPlatform(DesktopPaths.local());
        if (exists) {
          await _createSharedTarget(target);
        }

        // When
        await files.writeConfiguration(target, '{"hooks": {}}');

        // Then
        expect(await target.readAsString(), '{"hooks": {}}');
        _expectPrivateAcl(await _readAcl(target.path));
      },
      skip: !Platform.isWindows,
    );
  }
}

const _targetScenarios = [
  ('a missing configuration file', false),
  ('a configuration file readable by Everyone', true),
];

Future<Directory> _testRoot() async {
  final root = await Directory.systemTemp.createTemp('prompt-storer-acl-test-');
  addTearDown(() => root.delete(recursive: true));
  return root;
}

Future<void> _createSharedTarget(File target) async {
  await target.writeAsString('{}');
  await _runPowerShell(target.path, r'''
$acl = Get-Acl -LiteralPath $path
$everyone = [System.Security.Principal.SecurityIdentifier]::new('S-1-1-0')
$acl.SetAccessRule([System.Security.AccessControl.FileSystemAccessRule]::new(
  $everyone, 'Read', 'Allow'))
Set-Acl -LiteralPath $path -AclObject $acl
''');
  expect((await _readAcl(target.path))['sids'], contains('S-1-1-0'));
}

Future<Map<String, Object?>> _readAcl(String path) async {
  final json = await _runPowerShell(path, r'''
$acl = Get-Acl -LiteralPath $path
$sidType = [System.Security.Principal.SecurityIdentifier]
$rules = $acl.GetAccessRules($true, $true, $sidType)
[pscustomobject]@{
  protected = $acl.AreAccessRulesProtected
  user = [System.Security.Principal.WindowsIdentity]::GetCurrent().User.Value
  sids = @($rules | ForEach-Object { $_.IdentityReference.Value })
} | ConvertTo-Json -Compress
''');
  return (jsonDecode(json) as Map).cast<String, Object?>();
}

void _expectPrivateAcl(Map<String, Object?> acl) {
  expect(acl['protected'], isTrue);
  expect(acl['sids'], unorderedEquals({acl['user'], 'S-1-5-18'}));
}

Future<String> _runPowerShell(String path, String script) async {
  final systemRoot = Platform.environment['SystemRoot'] ?? r'C:\Windows';
  final command = [
    r"$ErrorActionPreference = 'Stop'",
    '\$path = ${path.powerShellLiteral}',
    script,
  ].join('\n');
  final result = await Process.run(
    systemRoot.powerShellExecutable,
    command.powerShellArguments,
  );
  expect(result.exitCode, 0, reason: result.stderr.toString());
  return result.stdout as String;
}
