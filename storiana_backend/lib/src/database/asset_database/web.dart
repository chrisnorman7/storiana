// ignore_for_file: avoid_print

import 'package:drift/drift.dart';
import 'package:drift/wasm.dart';
import 'package:flutter/services.dart';
import 'package:path/path.dart' as path;
import 'package:storiana_backend/storiana_backend.dart';

/// Create the database.
GameDatabase loadDatabase(GameInformation gameInformation) {
  final filename = path.basename(gameInformation.assetKey);
  return GameDatabase(
    DatabaseConnection.delayed(
      Future(() async {
        final result = await WasmDatabase.open(
          databaseName: filename,
          sqlite3Uri: Uri.parse('sqlite3.wasm'),
          driftWorkerUri: Uri.parse('drift_worker.dart.js'),
          initializeDatabase: () async {
            final data = await rootBundle.load(gameInformation.assetKey);
            return data.buffer.asUint8List(
              data.offsetInBytes,
              data.lengthInBytes,
            );
          },
        );
        if (result.missingFeatures.isNotEmpty) {
          print(
            'Using ${result.chosenImplementation} due to missing browser '
            'features: ${result.missingFeatures}',
          );
        }
        return result.resolvedExecutor;
      }),
    ),
  );
}
