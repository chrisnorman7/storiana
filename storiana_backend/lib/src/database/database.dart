import 'package:drift/drift.dart';
import 'package:storiana_backend/_constants.dart';
import 'package:storiana_backend/_enums.dart';
import 'package:storiana_backend/src/database/tables.dart';

part 'database.g.dart';

/// The database to use.
@DriftDatabase(
  tables: [
    SoundCollections,
    SoundDatas,
    SoundReferences,
    Zones,
    WorldFlags,
    Rooms,
    RoomActions,
    RoomActionConditions,
    RoomActionEffects,
    StartingPoints,
    StartingPointWorldFlagValues,
    GameConfigurations,
  ],
)
class GameDatabase extends _$GameDatabase {
  /// Create an instance.
  GameDatabase(super.executor);

  /// The schema version.
  @override
  int get schemaVersion => 3;

  /// Handle migrations.
  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.addColumn(gameConfigurations, gameConfigurations.fadeIn);
        await m.addColumn(gameConfigurations, gameConfigurations.fadeOut);
      }
      if (from < 3) {
        await m.addColumn(rooms, rooms.ambianceSoundId);
      }
    },
  );
}
