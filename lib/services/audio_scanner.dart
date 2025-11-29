import 'dart:io';
import 'package:path_provider/path_provider.dart';

class AudioScanner {
  static Future<List<FileSystemEntity>> getLocalAudioFiles() async {
    final directory = await getExternalStorageDirectory();

    if (directory == null) return [];

    final audioFiles = directory
        .listSync(recursive: true, followLinks: false)
        .where(
          (entity) =>
              entity is File && entity.path.toLowerCase().endsWith(".mp3"),
        )
        .toList();

    return audioFiles;
  }
}
