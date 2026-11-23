import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:backstreets_widgets/screens.dart';
import 'package:backstreets_widgets/widgets.dart';
import 'package:flutter_audio_games/flutter_audio_games.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_soloud/flutter_soloud.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storiana_backend/database.dart';
import 'package:storiana_backend/enums.dart';
import 'package:storiana_backend/json.dart';
import 'package:storiana_backend/providers.dart';
import 'package:storiana_backend/storiana_backend.dart';
import 'package:storiana_backend/widgets.dart';

final _random = Random();

/// The main playing screen.
class PlayGame extends ConsumerStatefulWidget {
  /// Create an instance.
  const PlayGame({required this.file, required this.playerOptions, super.key});

  /// The file to load the database from.
  final File file;

  /// The player options to use.
  final PlayerOptions playerOptions;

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

  /// The currently-playing music.
  PlayingSoundReference? _music;

  /// The playing room description.
  PlayingSoundReference? _roomDescription;

  /// The game configuration to use.
  late GameConfiguration configuration;

  /// Initialise state.
  @override
  void initState() {
    _acceptInput = true;
    super.initState();
  }

  /// Dispose of the widget.
  @override
  void dispose() {
    _stopMusic();
    _stopRoomDescription();
    super.dispose();
  }

  /// Build a widget.
  @override
  Widget build(BuildContext context) {
    if (!SoLoud.instance.isInitialized) {
      SoLoud.instance.init().then((_) => setState(() {}));
      return const LoadingScreen();
    }
    database = ref.watch(databaseProvider(widget.file));
    final value = ref.watch(gameConfigurationProvider(database));
    return AsyncValueBuilder(
      value: value,
      builder: (config) {
        configuration = config;
        final player = _player;
        if (player == null) {
          _playMusic(configuration.musicId);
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
        if (zone.musicId != _music?.id) {
          _playMusic(zone.musicId);
        }
        _playRoomDescription(room.descriptionSoundId);
        return SimpleScaffold(
          title: configuration.name,
          body: GameShortcuts(
            shortcuts: [
              for (final (:button, :shortcut) in buttons)
                GameShortcut(
                  title: 'Press button ${button.name}',
                  shortcut: shortcut,
                  onStart: (innerContext) => _pressButton(button),
                ),
            ],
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

  /// Stop the music playing.
  Future<void> _stopMusic() async {
    final music = _music;
    _music = null;
    await music?.handle.stop(fadeOutTime: configuration.fadeOut);
  }

  /// Start music playing.
  Future<void> _playMusic(int? soundReferenceId) async {
    if (soundReferenceId == null) {
      await _stopMusic();
      return;
    }
    final reference = await ref.read(
      soundReferenceProvider((database: database, id: soundReferenceId)).future,
    );
    if (mounted) {
      final music = await context.playSound(
        SoundFromDatabase(
          database: database,
          id: reference.soundData.id,
          destroy: false,
          looping: true,
          volume: 0.0,
        ),
      );
      music.volume.fade(reference.reference.volume, configuration.fadeIn);
      await _stopMusic();
      if (mounted) {
        _music = PlayingSoundReference(id: soundReferenceId, handle: music);
      } else {
        await music.stop();
      }
    }
  }

  /// Stop the room description playing.
  Future<void> _stopRoomDescription() async {
    final description = _roomDescription;
    _roomDescription = null;
    await description?.handle.stop();
  }

  /// Start the room description playing.
  Future<void> _playRoomDescription(int? soundReferenceId) async {
    if (soundReferenceId == null) {
      await _stopRoomDescription();
      return;
    }
    final reference = await ref.read(
      soundReferenceProvider((database: database, id: soundReferenceId)).future,
    );
    if (mounted) {
      final description = await context.playSound(
        SoundFromDatabase(
          database: database,
          id: reference.soundData.id,
          destroy: false,
          volume: reference.reference.volume,
        ),
      );
      await _stopRoomDescription();
      if (mounted) {
        _roomDescription = PlayingSoundReference(
          id: soundReferenceId,
          handle: description,
        );
      } else {
        await description.stop();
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
      }
    }
    final player = _player!..roomId = _location.room.id;
    await widget.playerOptions.savePlayer(database, player);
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
      final reference = await ref.read(
        soundReferenceProvider((database: database, id: soundId)).future,
      );
      if (mounted) {
        final result = await context.loadAndPlaySound(
          SoundFromDatabase(
            database: database,
            id: reference.soundData.id,
            destroy: true,
            volume: reference.reference.volume,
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
}
