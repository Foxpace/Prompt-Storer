import 'dart:io';

import 'powershell.dart';

/// Restricts Windows files and directories to the current account and SYSTEM.
final class PowerShellFiles {
  PowerShellFiles(String systemRoot)
    : _executable = systemRoot.powerShellExecutable;

  final String _executable;

  Future<void> restrictAccess(String path, {bool directory = false}) async {
    final command = [
      r"$ErrorActionPreference = 'Stop'",
      '\$path = ${path.powerShellLiteral}',
      '\$directory = ${directory ? r'$true' : r'$false'}',
      _restrictAccess,
    ].join('\n');
    final result = await Process.run(_executable, command.powerShellArguments);
    if (result.exitCode != 0) {
      throw FileSystemException('Cannot set private permissions', path);
    }
  }
}

const _restrictAccess = r'''
$acl = Get-Acl -LiteralPath $path
$acl.SetAccessRuleProtection($true, $false)
$sidType = [System.Security.Principal.SecurityIdentifier]
foreach ($rule in $acl.GetAccessRules($true, $false, $sidType)) {
  $acl.RemoveAccessRuleSpecific($rule)
}
$inheritance = if ($directory) { 'ContainerInherit, ObjectInherit' } else { 'None' }
$user = [System.Security.Principal.WindowsIdentity]::GetCurrent().User
$system = [System.Security.Principal.SecurityIdentifier]::new('S-1-5-18')
foreach ($sid in @($user, $system)) {
  $rule = [System.Security.AccessControl.FileSystemAccessRule]::new(
    $sid, 'FullControl', $inheritance, 'None', 'Allow')
  $acl.SetAccessRule($rule)
}
Set-Acl -LiteralPath $path -AclObject $acl
''';
