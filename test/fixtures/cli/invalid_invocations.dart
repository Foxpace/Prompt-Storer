const invalidInvocations = [
  (
    'a file without a provider',
    ['sync', '--file', 'archive.jsonl'],
    '--file requires --provider.',
  ),
  (
    'an extra doctor argument',
    ['doctor', 'extra'],
    'does not take any arguments',
  ),
  ('a missing show ID', ['show'], 'show requires one session ID.'),
  (
    'two export IDs',
    ['export', 'first', 'second'],
    'export accepts at most one session ID.',
  ),
  (
    'the removed watch command',
    ['watch'],
    'Could not find a command named "watch".',
  ),
  (
    'an invalid filter date',
    ['list', '--until', 'tomorrow'],
    '--until requires an ISO 8601 date or timestamp.',
  ),
  (
    'a preview without a provider',
    ['install-hooks', '--print'],
    '--print requires --provider.',
  ),
];
