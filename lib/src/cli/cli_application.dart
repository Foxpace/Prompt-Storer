import '../capture/archive_sync.dart';
import '../capture/source_paths.dart';
import '../hooks/hook_capture.dart';
import 'archive_commands.dart';
import 'command_runner.dart';
import 'commands/collect_hook_command.dart';
import 'commands/doctor_command.dart';
import 'commands/export_command.dart';
import 'commands/hook_command.dart';
import 'commands/init_command.dart';
import 'commands/install_hooks_command.dart';
import 'commands/list_command.dart';
import 'commands/show_command.dart';
import 'commands/sync_command.dart';
import 'commands/uninstall_hooks_command.dart';
import 'hook_setup.dart';

PromptStorerRunner createCommandRunner({
  required ArchiveCommands archive,
  required ArchiveSync sync,
  required SourcePaths paths,
  required HookSetup hooks,
  required HookCapture capture,
  required Stream<List<int>> notifications,
  required String? workerRecord,
  required StringSink output,
  required StringSink errors,
}) => PromptStorerRunner(output, [
  InitCommand(archive),
  SyncCommand(sync, paths, (output: output, errors: errors)),
  ListCommand(archive),
  ShowCommand(archive),
  ExportCommand(archive),
  InstallHooksCommand(hooks),
  UninstallHooksCommand(hooks),
  DoctorCommand(hooks),
  HookCommand(capture, notifications),
  CollectHookCommand(capture, workerRecord),
]);
