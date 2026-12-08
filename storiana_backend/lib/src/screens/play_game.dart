import 'dart:async';
import 'dart:math';

import 'package:backstreets_widgets/screens.dart';
import 'package:backstreets_widgets/widgets.dart';
import 'package:flutter_audio_games/flutter_audio_games.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_soloud/flutter_soloud.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storiana_backend/storiana_backend.dart';

final _random = Random();

/// The types of sound which can play.
enum PlayingSoundType {
  /// The room ambiance.
  ambiance(true),

  /// The room description.
  description(false),

  /// The zone music.
  music(true);

  /// Create an instance.
  const PlayingSoundType(this.looping);

  /// Whether to loop the sounds for this type.
  final bool looping;
}

/// The main playing screen.
class PlayGame extends ConsumerStatefulWidget {
  /// Create an instance.
  const PlayGame({
    required this.database,
    required this.playerOptions,
    this.gamePlayer,
    super.key,
  });

  /// The database to use.
  final GameDatabase database;

  /// The player options to use.
  final PlayerOptions playerOptions;

  /// The game player to use.
  ///
  /// If [gamePlayer] is `null`, then the game player will be chosen by the user
  /// and saved when they move.
  ///
  /// If [gamePlayer] is `null`, then the game will start with [gamePlayer], and
  /// [playerOptions] will not be saved.
  final GamePlayer? gamePlayer;

  /// Create state for this widget.
  @override
  PlayGameState createState() => PlayGameState();
}

/// State for [PlayGame].
class PlayGameState extends ConsumerState<PlayGame> {
  /// Whether to accept input or not.
  late bool _acceptInput;

  /// Get the database.
  late GameDatabase database;

  /// The playing character.
  GamePlayer? _player;

  /// The location of the player.
  late PlayerLocation _location;

  /// The currently playing sounds.
  late Map<PlayingSoundType, PlayingSoundReference?> _playingSounds;

  /// The game configuration to use.
  late GameConfiguration configuration;

  /// Initialise state.
  @override
  void initState() {
    database = widget.database;
    super.initState();
    final player = widget.gamePlayer;
    if (player != null) {
      _acceptInput = false;
      _player = player;
      _location = const PlayerLocation(
        zone: Zone(id: -1, name: 'Temporary Zone'),
        room: Room(id: -1, name: 'Temporary Room', zoneId: -1),
      );
      _maybeMovePlayer(player.roomId);
    } else {
      _acceptInput = true;
    }
    _playingSounds = {};
  }

  /// Dispose of the widget.
  @override
  void dispose() {
    PlayingSoundType.values.forEach(_stopSound);
    super.dispose();
  }

  /// Build a widget.
  @override
  Widget build(BuildContext context) {
    if (!SoLoud.instance.isInitialized) {
      SoLoud.instance.init().then((_) => setState(() {}));
      return const LoadingScreen();
    }
    final value = ref.watch(gameConfigurationProvider(database));
    return AsyncValueBuilder(
      value: value,
      builder: (config) {
        configuration = config;
        final player = _player;
        if (player == null) {
          _playSound(PlayingSoundType.music, configuration.musicId);
          final value = ref.watch(startingPointsProvider(database));
          return SimpleScaffold(
            title: 'Select Player',
            body: AsyncValueBuilder(
              value: value,
              builder: (startingPoints) {
                if (startingPoints.isEmpty) {
                  return const AlertText(
                    text: 'This game has been made unplayable by its designer.',
                  );
                }
                return ListView.builder(
                  itemBuilder: (context, index) {
                    final startingPoint = startingPoints[index];
                    return StartingPointListTile(
                      database: database,
                      startingPoint: startingPoint,
                      onDone: (player) async {
                        final location = await ref.read(
                          roomProvider((database: database, id: player.roomId))
                              .future,
                        );
                        if (mounted) {
                          setState(() {
                            _player = player;
                            _location = location;
                          });
                        }
                      },
                      autofocus: index == 0,
                    );
                  },
                  itemCount: startingPoints.length,
                  shrinkWrap: true,
                );
              },
            ),
          );
        }
        final location = _location;
        final zone = location.zone;
        final room = location.room;
        final buttons =
            <({RoomActionButton button, GameShortcutsShortcut shortcut})>[
              (
                button: RoomActionButton.a,
                shortcut: GameShortcutsShortcut.arrowUp,
              ),
              (
                button: RoomActionButton.b,
                shortcut: GameShortcutsShortcut.arrowRight,
              ),
              (
                button: RoomActionButton.c,
                shortcut: GameShortcutsShortcut.arrowDown,
              ),
              (
                button: RoomActionButton.d,
                shortcut: GameShortcutsShortcut.arrowLeft,
              ),
            ];
        _playSound(PlayingSoundType.music, zone.musicId);
        _playSound(PlayingSoundType.ambiance, room.ambianceSoundId);
        _playSound(PlayingSoundType.description, room.descriptionSoundId);
        final shortcuts = [
          for (final (:button, :shortcut) in buttons)
            GameShortcut(
              title: 'Press button ${button.name}',
              shortcut: shortcut,
              onStart: (innerContext) => _pressButton(button),
            ),
          GameShortcut(
            title: 'Replay room description',
            shortcut: GameShortcutsShortcut.keyR,
            onStart: (innerContext) {
              _stopSound(PlayingSoundType.description);
              _playSound(PlayingSoundType.description, room.descriptionSoundId);
            },
          ),
        ];
        shortcuts.add(
          GameShortcut(
            title: 'Keyboard help',
            shortcut: GameShortcutsShortcut.slash,
            shiftKey: true,
            onStart: (innerContext) => innerContext.fadeMusicAndPushWidget(
              (_) => GameShortcutsHelpScreen(shortcuts: shortcuts),
            ),
          ),
        );
        return SimpleScaffold(
          title: configuration.name,
          body: GameShortcuts(
            shortcuts: shortcuts,
            child: Text('${zone.name} : ${room.name}'),
          ),
        );
      },
      error: ErrorScreen.withPositional,
      loading: LoadingScreen.new,
    );
  }

  /// Press [button].
  Future<void> _pressButton(RoomActionButton button) async {
    if (!_acceptInput) {
      return;
    }
    final actions = await ref.read(
      roomActionsProvider((database: database, room: _location.room)).future,
    );
    for (final action in actions) {
      if (action.button == button) {
        if (!mounted) {
          return;
        }
        return _handleAction(action);
      }
    }
  }

  /// Stop the looping sound referred to by [soundType].
  void _stopSound(PlayingSoundType soundType) {
    final oldHandle = _playingSounds.remove(soundType);
    oldHandle?.handle?.stop(fadeOutTime: configuration.fadeOut);
  }

  /// Start music playing.
  Future<void> _playSound(
    PlayingSoundType soundType,
    int? soundReferenceId,
  ) async {
    if (soundReferenceId == null) {
      _stopSound(soundType);
      return;
    }
    final reference = await database.managers.soundReferences
        .filter((f) => f.id.equals(soundReferenceId))
        .getSingle();
    if (mounted) {
      final current = _playingSounds[soundType];
      if (current != null && current.id == soundReferenceId) {
        current.handle.volume.value = reference.volume;
      } else {
        final handle = await context.playSound(
          SoundFromDatabase.fromSoundReference(
            database: database,
            soundReference: reference,
            destroy: false,
            looping: soundType.looping,
            volume: 0.0,
          ),
        );
        handle.volume.fade(reference.volume, configuration.fadeIn);
        _stopSound(soundType);
        if (mounted) {
          _playingSounds[soundType] = PlayingSoundReference(
            id: soundReferenceId,
            handle: handle,
          );
        } else {
          await handle.stop();
        }
      }
    }
  }

  /// Maybe move the player.
  Future<void> _maybeMovePlayer(int? destinationId) async {
    if (destinationId != null) {
      _location = await ref.read(
        roomProvider((database: database, id: destinationId)).future,
      );
      if (mounted) {
        setState(() {
          _acceptInput = true;
        });
        await _playSound(
          PlayingSoundType.ambiance,
          _location.room.ambianceSoundId,
        );
      }
    }
    _player!.roomId = _location.room.id;
    await _savePlayer();
  }

  /// Returns the boolean state of [condition] in the context of [playerFlags].
  bool _conditionPasses({
    required RoomActionCondition condition,
    required Map<int, int> playerFlags,
  }) {
    final value = playerFlags[condition.worldFlagId]!;
    switch (condition.logicalOperator) {
      case LogicalOperator.lessThan:
        return value < condition.value;
      case LogicalOperator.greaterThan:
        return value > condition.value;
      case LogicalOperator.isEqual:
        return value == condition.value;
      case LogicalOperator.notEqual:
        return value != condition.value;
    }
  }

  /// Returns a [bool] to indicate whether [action] can be ran or not.
  Future<bool> _canRunAction({
    required RoomAction action,
    required Map<int, int> playerFlags,
  }) async {
    final flags = await ref.read(worldFlagsProvider(database).future);
    for (final flag in flags) {
      playerFlags.putIfAbsent(flag.id, () => flag.defaultValue);
    }
    final conditions = await ref.read(
      roomActionConditionsProvider((database: database, action: action)).future,
    );
    for (final condition in conditions) {
      if (!_conditionPasses(condition: condition, playerFlags: playerFlags)) {
        return false;
      }
    }
    return true;
  }

  /// Apply the given [effect] to [playerFlags].
  Future<void> _applyEffect({
    required RoomActionEffect effect,
    required Map<int, int> playerFlags,
  }) async {
    final value = playerFlags[effect.worldFlagId]!;
    final flag = await ref.read(
      worldFlagProvider((database: database, id: effect.worldFlagId)).future,
    );
    final defaultValue = flag.defaultValue;
    final effectValue = effect.value ?? defaultValue;
    final int newValue;
    switch (effect.operator) {
      case WorldFlagOperator.absolute:
        newValue = effectValue;
      case WorldFlagOperator.add:
        newValue = value + effectValue;
      case WorldFlagOperator.random:
        if (flag.stateNames.isEmpty) {
          if (effectValue > 0) {
            newValue = _random.nextInt(effectValue);
          } else {
            newValue = 0;
          }
        } else {
          newValue = _random.nextInt(flag.stateNames.length);
        }
    }
    playerFlags[effect.worldFlagId] = newValue;
  }

  /// Handle the given [action].
  Future<void> _handleAction(RoomAction action) async {
    final player = _player!;
    final playerFlags = player.worldFlagValues;
    if (!await _canRunAction(action: action, playerFlags: playerFlags)) {
      return;
    }
    final soundId = action.soundId;
    for (final effect in await ref.read(
      roomActionEffectsProvider((database: database, action: action)).future,
    )) {
      await _applyEffect(effect: effect, playerFlags: playerFlags);
    }
    if (soundId != null) {
      _acceptInput = false;
      final reference = await database.managers.soundReferences
          .filter((f) => f.id.equals(soundId))
          .getSingle();
      if (mounted) {
        final result = await context.loadAndPlaySound(
          SoundFromDatabase.fromSoundReference(
            database: database,
            soundReference: reference,
            destroy: true,
          ),
        );
        Timer(result.source.length, () async {
          await _maybeMovePlayer(action.destinationId);
        });
      }
    } else {
      await _maybeMovePlayer(action.destinationId);
    }
  }

  /// Save the current player.
  Future<void> _savePlayer() async {
    if (widget.gamePlayer != null) {
      return;
    }
    final player = _player!;
    await widget.playerOptions.savePlayer(database, player);
  }
}
