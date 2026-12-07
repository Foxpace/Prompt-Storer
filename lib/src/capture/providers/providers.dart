import 'dart:io';

import '../importer.dart';
import '../source.dart';
import 'claude.dart';
import 'codex.dart';
import 'copilot.dart';

TranscriptImporter providerTranscriptImporter(File Function(String) fileAt) =>
    TranscriptImporter({
      Provider.codex: CodexTranscriptImporter(fileAt),
      Provider.claude: ClaudeTranscriptImporter(fileAt),
      Provider.copilot: CopilotTranscriptImporter(fileAt),
    });
