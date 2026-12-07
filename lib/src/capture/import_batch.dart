import '../archive/event_records.dart';
import '../support/records.dart';
import 'transcript.dart';

class ImportBatch {
  final Json sessionFields = {};
  final Map<String, ArchiveEvent> events = {};
  final Set<String> models = {};
  String? earliestActivityAt;
  String? latestActivityAt;
  var linesRead = 0;

  bool get hasSessionData => sessionFields.isNotEmpty || events.isNotEmpty;

  void addProjection(LineProjection line, {required int endOffset}) {
    final hasNoProjection = line.events.isEmpty && line.sessionFields.isEmpty;
    if (hasNoProjection) {
      return;
    }
    sessionFields.addAll(line.sessionFields);
    earliestActivityAt = earliestActivityAt.earliestWith(line.timestamp);
    latestActivityAt = latestActivityAt.latestWith(line.timestamp);
    if (line.transcript.model case final model?) {
      models.add(model);
    }
    var part = 0;
    for (final eventEntry in line.events.entries) {
      final event = eventEntry.value.copyWith(sequence: endOffset, part: part);
      part++;
      if (event.model.nonEmptyString case final model?) {
        models.add(model);
      }
      events.update(
        eventEntry.key,
        (previous) => event.mergeOver(previous),
        ifAbsent: () => event,
      );
    }
  }
}
