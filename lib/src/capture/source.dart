import '../support/records.dart';
import 'transcript_layout.dart';

enum Provider {
  codex(CodexTranscriptLayout()),
  claude(ClaudeTranscriptLayout()),
  copilot(CopilotTranscriptLayout());

  const Provider(this.transcriptLayout);

  final TranscriptLayout transcriptLayout;
}

class Source {
  Source(this.provider, this.path, {this.parentId});

  final Provider provider;
  final String path;
  final String? parentId;

  String get cursorKey => [provider.name, path].jsonFingerprint;
  String get defaultId => provider.transcriptLayout.defaultId(path);
}
