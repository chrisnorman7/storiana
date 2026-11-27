import 'package:flutter_audio_games/flutter_audio_games.dart';
import 'package:flutter_soloud/flutter_soloud.dart';
import 'package:storiana_backend/_database.dart';

/// A sound to play from [database].
class SoundFromDatabase extends LoadableSound {
  /// Create an instance.
  const SoundFromDatabase({
    required this.database,
    required this.id,
    required super.destroy,
    super.loadMode = LoadMode.memory,
    super.looping = false,
    super.loopingStart = Duration.zero,
    super.paused = false,
    super.position = unpanned,
    super.relativePlaySpeed = 1.0,
    super.volume = 0.7,
  });

  /// The database to use.
  final GameDatabase database;

  /// The ID of the sound to play.
  final int id;

  /// Return a copy this sound.
  @override
  Sound copyWith({
    bool? destroy,
    LoadMode? loadMode,
    double? volume,
    bool? looping,
    Duration? loopingStart,
    SoundPosition? position,
    bool? paused,
    double? relativePlaySpeed,
  }) => SoundFromDatabase(
    database: database,
    id: id,
    destroy: destroy ?? this.destroy,
    loadMode: loadMode ?? this.loadMode,
    looping: looping ?? this.looping,
    loopingStart: loopingStart ?? this.loopingStart,
    paused: paused ?? this.paused,
    position: position ?? this.position,
    relativePlaySpeed: relativePlaySpeed ?? this.relativePlaySpeed,
    volume: volume ?? this.volume,
  );

  /// Get a URI for this sound.
  @override
  String get internalUri => '${database.hashCode}:#$id';

  /// Load the sound.
  @override
  Future<AudioSource> load() async {
    final data = await database.managers.soundDatas
        .filter((f) => f.id.equals(id))
        .getSingle();
    return SoLoud.instance.loadMem(
      '#$id',
      data.data,
      autoDispose: destroy,
      mode: loadMode,
    );
  }
}
