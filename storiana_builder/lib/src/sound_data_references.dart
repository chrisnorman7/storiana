import 'package:storiana_backend/storiana_backend.dart';

/// A class which holds references to a p[SoundData] instance.
class SoundDataReferences {
  /// Create an instance.
  const SoundDataReferences._({
    required this.configuration,
    required this.startingPoints,
    required this.zones,
    required this.rooms,
    required this.actions,
  });

  /// Create an instance.
  ///
  /// This method finds all references to [soundData] in [database].
  static Future<SoundDataReferences> findReferences({
    required GameDatabase database,
    required SoundData soundData,
  }) async {
    final id = soundData.id;
    return SoundDataReferences._(
      configuration: await database.managers.gameConfigurations
          .filter((f) => f.musicId.id.equals(id))
          .getSingleOrNull(),
      startingPoints: await database.managers.startingPoints
          .filter((f) => f.earconId.id.equals(id))
          .get(),
      zones: await database.managers.zones
          .filter((f) => f.musicId.id.equals(id))
          .get(),
      rooms: await database.managers.rooms
          .filter((f) => f.descriptionSoundId.id.equals(id))
          .get(),
      actions: await database.managers.roomActions
          .filter((f) => f.soundId.id.equals(id))
          .get(),
    );
  }

  /// The configuration whose music is the [SoundData] in question.
  final GameConfiguration? configuration;

  /// The list of starting points who use the [SoundData] as an earcon.
  final List<StartingPoint> startingPoints;

  /// The list of zones who use the [SoundData] as music.
  final List<Zone> zones;

  /// The rooms who use the [SoundData] as their descriptions.
  final List<Room> rooms;

  /// The list of actions which use the [SoundData] as their sound.
  final List<RoomAction> actions;

  /// Returns `true` if there are any references.
  bool get hasReferences =>
      configuration != null ||
      startingPoints.isNotEmpty ||
      zones.isNotEmpty ||
      rooms.isNotEmpty ||
      actions.isNotEmpty;
}
