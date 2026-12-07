import 'package:freezed_annotation/freezed_annotation.dart';

import '../archive/archive_session.dart';
import '../capture/source.dart';

part 'session_filter.freezed.dart';

@freezed
abstract class SessionFilter with _$SessionFilter {
  const SessionFilter._();

  const factory SessionFilter({
    Provider? provider,
    String? project,
    String? model,
    String? since,
    String? until,
  }) = _SessionFilter;

  bool matches(ArchiveSession session) {
    final matchesProvider = provider == null || session.provider == provider;
    final matchesModel = model == null || session.models.contains(model);
    return matchesProvider &&
        matchesModel &&
        session.matchesProject(project) &&
        _matchesActivityDate(session.lastActivityAt ?? '');
  }

  bool _matchesActivityDate(String timestamp) {
    final start = since;
    final end = until;
    // The lower bound is inclusive. The upper bound excludes undated sessions.
    final reachesStart = start == null || timestamp.compareTo(start) >= 0;
    final precedesEnd = end == null || timestamp.isBefore(end);
    return reachesStart && precedesEnd;
  }
}

extension _FilteredSessionLocation on ArchiveSession {
  bool matchesProject(String? project) {
    if (project == null) {
      return true;
    }
    final substring = project.toLowerCase();
    return [cwd, gitRoot, repository].nonNulls.any(
      (location) =>
          location.isNotEmpty && location.toLowerCase().contains(substring),
    );
  }
}

extension _ActivityTimestamp on String {
  bool isBefore(String end) => isNotEmpty && compareTo(end) < 0;
}
