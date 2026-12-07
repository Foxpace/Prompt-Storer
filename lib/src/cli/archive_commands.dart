import 'dart:io';

import '../archive/archive.dart';
import '../archive/archive_session.dart';
import '../archive/export.dart';
import '../archive/export_files.dart';
import '../support/user_exception.dart';
import 'session_filter.dart';

class ArchiveCommands {
  const ArchiveCommands(this._archive, this._output);

  final Archive _archive;
  final ArchiveOutput _output;

  Future<void> initialize() async {
    await _archive.withDatabase((_) async {}, initialize: true);
    _output.initialized(_archive.databasePath);
  }

  Future<void> list(SessionFilter filter, {required bool json}) =>
      _archive.withDatabase((database) async {
        final sessions = (await database.listSessions()).where(filter.matches);
        _output.list(sessions, json: json);
      });

  Future<void> show(String id, {required bool metadataOnly}) =>
      _archive.withReadSnapshot((database) async {
        final session = await database.findSession(id);
        await _output.write(
          ArchiveExporter(database),
          [session],
          (format: ExportFormat.markdown, metadataOnly: metadataOnly),
        );
      });

  Future<void> export(
    SessionFilter filter,
    ExportOptions options, {
    String? id,
    String? path,
  }) => _archive.withReadSnapshot((database) async {
    final sessions = id == null
        ? await database.listSessions()
        : [await database.findSession(id)];
    final selected = sessions.where(filter.matches).toList();
    if (selected.isEmpty) {
      throw const UserException('No matching sessions.');
    }
    await _output.write(
      ArchiveExporter(database),
      selected,
      options,
      path: path,
    );
  });
}

class ArchiveOutput {
  const ArchiveOutput(this._stdout, this._files);

  final IOSink _stdout;
  final ExportFiles _files;

  void initialized(String path) =>
      _stdout.writeln('Encrypted archive ready at $path');

  void list(Iterable<ArchiveSession> sessions, {required bool json}) =>
      _stdout.writeSessionList(sessions, json: json);

  Future<void> write(
    ArchiveExporter exporter,
    List<ArchiveSession> sessions,
    ExportOptions options, {
    String? path,
  }) => path == null
      ? exporter.writeSessions(_stdout, sessions, options)
      : _files.write(
          path,
          (output) => exporter.writeSessions(output, sessions, options),
        );
}
