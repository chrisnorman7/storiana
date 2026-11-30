import 'package:drift/drift.dart';
import 'package:storiana_backend/_constants.dart';
import 'package:storiana_backend/_enums.dart';

/// Convert to and from [Duration]s.
class DurationConverter extends TypeConverter<Duration, int> {
  /// Create an instance.
  const DurationConverter();

  /// Convert from [int] to [Duration].
  @override
  Duration fromSql(int fromDb) => Duration(microseconds: fromDb);

  /// Convert [Duration] to [int].
  @override
  int toSql(Duration value) => value.inMicroseconds;
}

/// Add an [id] column.
mixin IdMixin on Table {
  /// The id column.
  IntColumn get id => integer().autoIncrement()();
}

/// Add a [name] column.
mixin NameMixin on Table {
  /// The name column.
  TextColumn get name => text()();
}

/// The sound collections table.
class SoundCollections extends Table with IdMixin, NameMixin {}

/// The sound datas table.
class SoundDatas extends Table with IdMixin, NameMixin {
  /// The ID of the collection this sound belongs to.
  IntColumn get collectionId => integer().references(
    SoundCollections,
    #id,
    onDelete: KeyAction.restrict,
  )();

  /// The data of this sound.
  BlobColumn get data => blob()();
}

/// The sound references table.
class SoundReferences extends Table with IdMixin {
  /// The ID of the sound data.
  IntColumn get soundDataId =>
      integer().references(SoundDatas, #id, onDelete: KeyAction.restrict)();

  /// The volume to use.
  RealColumn get volume => real().withDefault(const Constant(0.7))();
}

/// The zones table.
class Zones extends Table with IdMixin, NameMixin {
  /// The ID of the sound data to use for music.
  IntColumn get musicId => integer()
      .references(SoundReferences, #id, onDelete: KeyAction.setNull)
      .nullable()();
}

/// The flags which can be used in this world.
class WorldFlags extends Table with IdMixin, NameMixin {
  /// The ID of a zone to organise this flag into.
  ///
  /// The [zoneId] is entirely for presentation purposes.
  IntColumn get zoneId => integer()
      .references(Zones, #id, onDelete: KeyAction.setNull)
      .nullable()();

  /// The default value.
  IntColumn get defaultValue => integer().withDefault(const Constant(0))();

  /// The names of possible values.
  ///
  /// In situations where values for flags are selected or entered, the
  /// following conditions apply:
  ///
  /// - If `stateNames` is an empty list, any value can be entered. The flag
  ///   becomes an integer value.
  /// - If `stateNames` is not empty, only the indices of values from
  ///   `stateNames` can be used. For example, with `["false", "true"]`, `0 ==
  ///   "false"`, and `"true" == 1`.
  TextColumn get stateNames => text()
      .withDefault(const Constant('[]'))
      .map(
        TypeConverter.json2<List<String>>(
          fromJson: (json) => (json as List).cast<String>(),
          toJson: (value) => value,
        ),
      )();
}

/// The rooms table.
class Rooms extends Table with IdMixin, NameMixin {
  /// The ID of the zone this room belongs to.
  IntColumn get zoneId =>
      integer().references(Zones, #id, onDelete: KeyAction.cascade)();

  /// The ID of the sound reference to use for the room ambiance.
  @ReferenceName('ambiances')
  IntColumn get ambianceSoundId => integer()
      .references(SoundReferences, #id, onDelete: KeyAction.setNull)
      .nullable()();

  /// The ID of the sound reference to use for the room description.
  @ReferenceName('descriptions')
  IntColumn get descriptionSoundId => integer()
      .references(SoundReferences, #id, onDelete: KeyAction.setNull)
      .nullable()();
}

/// The room actions table.
class RoomActions extends Table with IdMixin, NameMixin {
  /// The ID of the room which this action belongs to.
  @ReferenceName('actions')
  IntColumn get roomId =>
      integer().references(Rooms, #id, onDelete: KeyAction.cascade)();

  /// The [RoomActionButton] which must be pressed for this action to trigger.
  IntColumn get button => intEnum<RoomActionButton>()();

  /// The ID of the sound data to play when this action is triggered.
  IntColumn get soundId => integer()
      .references(SoundReferences, #id, onDelete: KeyAction.setNull)
      .nullable()();

  /// The ID of the room to move the player to when this action is triggered.
  ///
  /// If [destinationId] is `null`, the player will remain in the current room.
  @ReferenceName('entranceActions')
  IntColumn get destinationId => integer()
      .references(Rooms, #id, onDelete: KeyAction.restrict)
      .nullable()();

  /// The priority of an action.
  ///
  /// Actions will be ordered by [priority] ascending, and only the first one
  /// whose condition(s) match will be triggered.
  IntColumn get priority => integer().withDefault(const Constant(0))();
}

/// The room actions conditions table.
///
/// If  an entry in the [RoomActions] table has 0 conditions attached to it, it
/// will always match when its key is pressed.
class RoomActionConditions extends Table with IdMixin {
  /// The ID of the room action which this condition belongs to.
  IntColumn get roomActionId =>
      integer().references(RoomActions, #id, onDelete: KeyAction.cascade)();

  /// The ID of a world flag to reference.
  IntColumn get worldFlagId =>
      integer().references(WorldFlags, #id, onDelete: KeyAction.restrict)();

  /// The logical operator to use.
  IntColumn get logicalOperator => intEnum<LogicalOperator>().withDefault(
    Constant(LogicalOperator.isEqual.index),
  )();

  /// The value at the right hand side of the condition.
  IntColumn get value => integer().withDefault(const Constant(0))();

  /// The unique keys to use.
  @override
  List<Set<Column>> get uniqueKeys => [
    {roomActionId, worldFlagId, logicalOperator, value},
  ];
}

/// The room action effects table.
class RoomActionEffects extends Table with IdMixin {
  /// The ID of the action which will trigger this effect.
  IntColumn get roomActionId =>
      integer().references(RoomActions, #id, onDelete: KeyAction.cascade)();

  /// The ID of a flag to set when this action is triggered.
  IntColumn get worldFlagId =>
      integer().references(WorldFlags, #id, onDelete: KeyAction.restrict)();

  /// How [value] should be interpreted.
  IntColumn get operator => intEnum<WorldFlagOperator>().withDefault(
    Constant(WorldFlagOperator.absolute.index),
  )();

  /// The value to set the flag to.
  ///
  /// If [value] is `null`, then the default value for that flag will be
  /// used.
  IntColumn get value => integer().nullable()();

  /// The unique keys to use.
  @override
  List<Set<Column>> get uniqueKeys => [
    {roomActionId, worldFlagId},
  ];
}

/// Starting points for new games and testing.
///
/// Before the game begins, the player must select one of these starting points
/// for themselves.
class StartingPoints extends Table with IdMixin, NameMixin {
  /// The room where the player begins.
  IntColumn get roomId =>
      integer().references(Rooms, #id, onDelete: KeyAction.restrict)();

  /// Whether this is a starting point which is visible to players.
  BoolColumn get forPlayers => boolean().withDefault(const Constant(true))();

  /// The ID of the sound data to use for an earcon.
  IntColumn get earconId => integer()
      .references(SoundReferences, #id, onDelete: KeyAction.setNull)
      .nullable()();
}

/// Add world flag starting values.
class StartingPointWorldFlagValues extends Table with IdMixin {
  /// The ID of the starting point to use.
  IntColumn get startingPointId =>
      integer().references(StartingPoints, #id, onDelete: KeyAction.cascade)();

  /// The ID of the world flag whose value will be set.
  IntColumn get worldFlagId =>
      integer().references(WorldFlags, #id, onDelete: KeyAction.restrict)();

  /// The starting value for the world flag.
  IntColumn get value => integer()();

  /// The unique keys to use.
  @override
  List<Set<Column>>? get uniqueKeys => [
    {startingPointId, worldFlagId},
  ];
}

/// The settings for a game.
///
/// Each game should have 0 or 1 row in the [GameConfigurations] table.
class GameConfigurations extends Table with IdMixin, NameMixin {
  /// The ID of the sound data to use for music.
  IntColumn get musicId => integer()
      .references(SoundReferences, #id, onDelete: KeyAction.setNull)
      .nullable()();

  /// The ID of this game.
  ///
  /// The [uuid] will be used as the key where player saves are stored.
  TextColumn get uuid => text().clientDefault(newId)();

  /// How long it will take to fade in music.
  IntColumn get fadeIn => integer()
      .map(const DurationConverter())
      .withDefault(
        Constant(const DurationConverter().toSql(const Duration(seconds: 3))),
      )();

  /// How long it will take to fade out music.
  IntColumn get fadeOut => integer()
      .map(const DurationConverter())
      .withDefault(
        Constant(const DurationConverter().toSql(const Duration(seconds: 5))),
      )();
}
