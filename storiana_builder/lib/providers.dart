import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

/// Provide the input devices that can be used for recording.
final inputDevicesProvider =
    FutureProvider.family<List<InputDevice>, AudioRecorder>(
      (ref, recorder) => recorder.listInputDevices(),
    );

/// Provide the app directory.
final appDirectoryProvider = FutureProvider<Directory>((ref) async {
  final documentsDirectory = await getApplicationDocumentsDirectory();
  final directory = Directory(
    path.join(documentsDirectory.path, 'interactive_fiction_builder'),
  );
  if (!directory.existsSync()) {
    directory.createSync(recursive: true);
  }
  return directory;
});

/// Provide the games directory.
final gamesDirectoryProvider = FutureProvider<Directory>((ref) async {
  final appDirectory = await ref.watch(appDirectoryProvider.future);
  final directory = Directory(path.join(appDirectory.path, 'games'));
  if (!directory.existsSync()) {
    directory.createSync(recursive: true);
  }
  return directory;
});

/// Provide all games in the games directory.
final gameFilesProvider = FutureProvider<List<File>>((ref) async {
  final directory = await ref.watch(gamesDirectoryProvider.future);
  return directory.listSync().whereType<File>().toList();
});
