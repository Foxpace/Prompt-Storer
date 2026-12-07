import 'dart:io';
import 'dart:typed_data';

import '../support/records.dart';

/// Reads bytes up to the file size observed when the import began.
class TranscriptFile {
  TranscriptFile(this._file, this._checkpointFile, this.size);

  final File _file;
  final RandomAccessFile _checkpointFile;
  final int size;

  Future<void> close() => _checkpointFile.close();

  Future<String> checkpointSignature(int offset) async {
    // Sample both ends of the processed region to catch common rewrites
    // without rereading the entire transcript on each checkpoint.
    const windowSize = 256;
    final bytesToRead = offset < windowSize ? offset : windowSize;
    await _checkpointFile.setPosition(0);
    final headBytes = await _checkpointFile.read(bytesToRead);
    await _checkpointFile.setPosition(offset - bytesToRead);
    final tailBytes = await _checkpointFile.read(bytesToRead);
    return [headBytes.sha256Hex, tailBytes.sha256Hex].jsonFingerprint;
  }

  /// Leave an incomplete final line for the next import.
  Stream<({int endOffset, List<int> bytes})> completeLinesFrom(
    int offset,
  ) async* {
    const newlineByte = 0x0a;
    final pendingLine = BytesBuilder(copy: false);
    var chunkOffset = offset;
    await for (final chunk in _file.openRead(offset, size)) {
      var segmentStart = 0;
      var newline = chunk.indexOf(newlineByte);
      while (newline != -1) {
        pendingLine.add(chunk.sublist(segmentStart, newline));
        yield (
          endOffset: chunkOffset + newline + 1,
          bytes: pendingLine.takeBytes(),
        );
        segmentStart = newline + 1;
        newline = chunk.indexOf(newlineByte, segmentStart);
      }
      if (segmentStart < chunk.length) {
        pendingLine.add(chunk.sublist(segmentStart));
      }
      chunkOffset += chunk.length;
    }
  }
}
