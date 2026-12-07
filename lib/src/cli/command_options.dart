import 'package:args/args.dart';

import '../capture/source.dart';
import '../support/records.dart';
import 'session_filter.dart';

extension ProviderOptions on ArgParser {
  void addProviderOption() => addOption(
    'provider',
    allowed: Provider.values.map((provider) => provider.name),
  );

  void addSessionFilterOptions() {
    addProviderOption();
    addOption('project', help: 'Match a project path or repository substring.');
    addOption('model', help: 'Match a recorded model exactly.');
    addOption(
      'since',
      help: 'Include sessions active on or after this UTC date or timestamp.',
    );
    addOption(
      'until',
      help: 'Include sessions active before this UTC date or timestamp.',
    );
  }
}

Provider? providerNamed(String? name) =>
    Provider.values.where((provider) => provider.name == name).firstOrNull;

extension SessionFilterOptions on ArgResults {
  Provider? get provider => providerNamed(option('provider'));

  SessionFilter readSessionFilter(Never Function(String) usageException) =>
      SessionFilter(
        provider: provider,
        project: option('project'),
        model: option('model'),
        since: _date('since', usageException),
        until: _date('until', usageException),
      );

  String? _date(String name, Never Function(String) usageException) {
    final value = option(name);
    if (value == null) {
      return null;
    }
    final date = DateTime.tryParse(value);
    if (date == null) {
      usageException('--$name requires an ISO 8601 date or timestamp.');
    }
    return date.interpretAsUtc().toUtcTimestamp();
  }
}
