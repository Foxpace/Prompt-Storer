// Five workdays a week, with two weeks off.
const _workdays = 250;

enum Workload {
  light(sessionsPerDay: 2, turnsPerSession: 6, eventsPerTurn: 12),
  regular(sessionsPerDay: 4, turnsPerSession: 8, eventsPerTurn: 20),
  heavy(sessionsPerDay: 6, turnsPerSession: 10, eventsPerTurn: 28);

  const Workload({
    required this.sessionsPerDay,
    required this.turnsPerSession,
    required this.eventsPerTurn,
  });

  final int sessionsPerDay;
  final int turnsPerSession;
  final int eventsPerTurn;

  int get sessions => _workdays * sessionsPerDay;
  int get eventsPerSession => turnsPerSession * eventsPerTurn;
  int get events => sessions * eventsPerSession;
}
