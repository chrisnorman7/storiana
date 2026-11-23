import 'dart:convert';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:storiana_backend/constants.dart';
import 'package:storiana_backend/database.dart';
import 'package:storiana_backend/json.dart';
import 'package:storiana_backend/storiana_backend.dart';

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

/// Provide a game database from a [File].
final databaseProvider = Provider.family<GameDatabase, File>((ref, file) {
  final db = GameDatabase(NativeDatabase(file));
  ref.onDispose(db.close);
  return db;
});

/// Provide the configuration for the given game database.
final gameConfigurationProvider =
    FutureProvider.family<GameConfiguration, GameDatabase>((ref, db) async {
      final maybe = await db.managers.gameConfigurations.getSingleOrNull();
      if (maybe == null) {
        return db.managers.gameConfigurations.createReturning(
          (o) => o(name: 'Untitled Game'),
        );
      }
      return maybe;
    });

/// Provide the zones in a game.
final zonesProvider = FutureProvider.family<List<Zone>, GameDatabase>(
  (ref, database) => database.managers.zones.orderBy((o) => o.name.asc()).get(),
);

/// Provide a single zone by its ID.
final zoneProvider =
    FutureProvider.family<Zone, ({GameDatabase database, int id})>((
      ref,
      arg,
    ) async {
      final zones = await ref.watch(zonesProvider(arg.database).future);
      return zones.firstWhere((zone) => zone.id == arg.id);
    });

/// Provide all rooms in the given zone.
final roomsProvider =
    FutureProvider.family<List<Room>, ({GameDatabase database, Zone zone})>(
      (ref, arg) => arg.database.managers.rooms
          .filter((f) => f.zoneId.id.equals(arg.zone.id))
          .orderBy((o) => o.name.asc())
          .get(),
    );

/// Provide a single room.
final roomProvider =
    FutureProvider.family<PlayerLocation, ({GameDatabase database, int id})>((
      ref,
      arg,
    ) async {
      final room = await arg.database.managers.rooms
          .filter((f) => f.id.equals(arg.id))
          .getSingle();
      final zone = await ref.watch(
        zoneProvider((database: arg.database, id: room.zoneId)).future,
      );
      await ref.watch(
        roomsProvider((database: arg.database, zone: zone)).future,
      );
      return PlayerLocation(zone: zone, room: room);
    });

/// Provide all sound collections.
final soundCollectionsProvider =
    FutureProvider.family<List<SoundCollection>, GameDatabase>(
      (ref, db) =>
          db.managers.soundCollections.orderBy((o) => o.name.asc()).get(),
    );

/// Provide a single sound collection.
final soundCollectionProvider =
    FutureProvider.family<SoundCollection, ({GameDatabase database, int id})>((
      ref,
      arg,
    ) async {
      final soundCollections = await ref.watch(
        soundCollectionsProvider(arg.database).future,
      );
      return soundCollections.firstWhere(
        (collection) => collection.id == arg.id,
      );
    });

/// Provide the sound datas in a sound collection.
final soundsProvider =
    FutureProvider.family<
      List<SoundData>,
      ({GameDatabase database, SoundCollection soundCollection})
    >((ref, arg) {
      final db = arg.database;
      final soundCollection = arg.soundCollection;
      return db.managers.soundDatas
          .filter((f) => f.collectionId.id.equals(soundCollection.id))
          .orderBy((o) => o.name.asc())
          .get();
    });

/// Provide a single sound.
final soundProvider =
    FutureProvider.family<SoundData, ({GameDatabase database, int id})>((
      ref,
      arg,
    ) async {
      final sound = await arg.database.managers.soundDatas
          .filter((f) => f.id.equals(arg.id))
          .getSingle();
      final soundCollection = await ref.watch(
        soundCollectionProvider((
          database: arg.database,
          id: sound.collectionId,
        )).future,
      );
      await ref.watch(
        soundsProvider((
          database: arg.database,
          soundCollection: soundCollection,
        )).future,
      );
      return sound;
    });

/// Provide a sound reference.
final soundReferenceProvider =
    FutureProvider.family<
      ({
        SoundReference reference,
        SoundData soundData,
        SoundCollection soundCollection,
      }),
      ({GameDatabase database, int id})
    >((ref, arg) async {
      final reference = await arg.database.managers.soundReferences
          .filter((f) => f.id.equals(arg.id))
          .getSingle();
      final soundData = await ref.watch(
        soundProvider((database: arg.database, id: reference.soundDataId))
            .future,
      );
      final soundCollection = await ref.watch(
        soundCollectionProvider((
          database: arg.database,
          id: soundData.collectionId,
        )).future,
      );
      return (
        reference: reference,
        soundData: soundData,
        soundCollection: soundCollection,
      );
    });

/// Provide all starting points.
final startingPointsProvider =
    FutureProvider.family<List<StartingPoint>, GameDatabase>(
      (ref, db) => db.managers.startingPoints
          .orderBy((o) => o.forPlayers.asc() & o.name.asc())
          .get(),
    );

/// Provide a single starting point.
final startingPointProvider =
    FutureProvider.family<StartingPoint, ({GameDatabase database, int id})>((
      ref,
      arg,
    ) async {
      final startingPoints = await ref.watch(
        startingPointsProvider(arg.database).future,
      );
      return startingPoints.firstWhere((p) => p.id == arg.id);
    });

/// Provide all world flags.
final worldFlagsProvider = FutureProvider.family<List<WorldFlag>, GameDatabase>(
  (ref, db) => db.managers.worldFlags.orderBy((o) => o.name.asc()).get(),
);

/// Provide a single world flag.
final worldFlagProvider =
    FutureProvider.family<WorldFlag, ({GameDatabase database, int id})>((
      ref,
      arg,
    ) async {
      final flags = await ref.watch(worldFlagsProvider(arg.database).future);
      return flags.firstWhere((flag) => flag.id == arg.id);
    });

/// Provide the world flag values for the given starting point.
final startingPointWorldFlagValuesProvider =
    FutureProvider.family<
      List<StartingPointWorldFlagValue>,
      ({GameDatabase database, StartingPoint startingPoint})
    >(
      (ref, arg) async => arg.database.managers.startingPointWorldFlagValues
          .filter((f) => f.startingPointId.id.equals(arg.startingPoint.id))
          .get(),
    );

/// Provide all actions for a room.
final roomActionsProvider =
    FutureProvider.family<
      List<RoomAction>,
      ({GameDatabase database, Room room})
    >(
      (ref, arg) => arg.database.managers.roomActions
          .filter((f) => f.roomId.id.equals(arg.room.id))
          .orderBy((o) => o.priority.asc())
          .get(),
    );

/// Provide a single room action by its ID.
final roomActionProvider =
    FutureProvider.family<RoomAction, ({GameDatabase database, int id})>((
      ref,
      arg,
    ) async {
      final action = await arg.database.managers.roomActions
          .filter((f) => f.id.equals(arg.id))
          .getSingle();
      final room = await ref.watch(
        roomProvider((database: arg.database, id: action.roomId)).future,
      );
      await ref.watch(
        roomActionsProvider((database: arg.database, room: room.room)).future,
      );
      return action;
    });

/// Provide all action conditions for a given action.
final roomActionConditionsProvider =
    FutureProvider.family<
      List<RoomActionCondition>,
      ({GameDatabase database, RoomAction action})
    >(
      (ref, arg) => arg.database.managers.roomActionConditions
          .filter((f) => f.roomActionId.id.equals(arg.action.id))
          .get(),
    );

/// Provide all room action effects.
final roomActionEffectsProvider =
    FutureProvider.family<
      List<RoomActionEffect>,
      ({GameDatabase database, RoomAction action})
    >(
      (ref, arg) => arg.database.managers.roomActionEffects
          .filter((f) => f.roomActionId.id.equals(arg.action.id))
          .get(),
    );

/// Provide player options.
final playerOptionsProvider = FutureProvider<PlayerOptions>((ref) async {
  final preferences = SharedPreferencesAsync();
  final maybe = await preferences.getString(playerOptionsPreferencesKey);
  if (maybe == null) {
    return const PlayerOptions(players: {});
  }
  try {
    final json = jsonDecode(maybe);
    return PlayerOptions.fromJson(json as Map<String, dynamic>);
    // ignore: avoid_catches_without_on_clauses
  } catch (_) {
    return const PlayerOptions(players: {});
  }
});
