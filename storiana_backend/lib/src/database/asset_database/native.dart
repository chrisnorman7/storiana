import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter/services.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:storiana_backend/storiana_backend.dart';

/// Load the database.
GameDatabase loadDatabase(GameInformation gameInformation) {
  final filename = path.basename(gameInformation.assetKey);
  return GameDatabase(
    LazyDatabase(() async {
      final tempDirectory = await getTemporaryDirectory();
      final directoryName = path.join(
        tempDirectory.path,
        gameInformation.organisation,
        gameInformation.name,
      );
      final directory = Directory(directoryName);
      if (!directory.existsSync()) {
        directory.createSync(recursive: true);
      }
      final fullPath = path.join(directory.path, filename);
      final file = File(fullPath);
      if (!file.existsSync()) {
        final data = await rootBundle.load(gameInformation.assetKey);
        final bytes = data.buffer.asUint8List(
          data.offsetInBytes,
          data.lengthInBytes,
        );
        await file.writeAsBytes(bytes);
      }
      return NativeDatabase.createInBackground(file);
    }),
  );
}
