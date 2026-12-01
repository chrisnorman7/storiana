import 'package:backstreets_widgets/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storiana_backend/_constants.dart';
import 'package:storiana_backend/_database.dart';
import 'package:storiana_backend/_json.dart';
import 'package:storiana_backend/_providers.dart';
import 'package:storiana_backend/_widgets.dart';

/// A [ListTile] which shows a [StartingPoint].
class StartingPointListTile extends ConsumerWidget {
  /// Create an instance.
  const StartingPointListTile({
    required this.database,
    required this.startingPoint,
    required this.onDone,
    this.autofocus = false,
    super.key,
  });

  /// The database to use.
  final GameDatabase database;

  /// The starting point to show.
  final StartingPoint startingPoint;

  /// The function to call when [startingPoint] has been selected.
  final ValueChanged<GamePlayer> onDone;

  /// Whether the [ListTile] should be autofocused.
  final bool autofocus;

  /// Build the widget.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(playerOptionsProvider);
    return AsyncValueBuilder.withDefaultValue(
      value: value,
      builder: (options) => PlaySoundReferenceSemantics(
        database: database,
        soundId: startingPoint.earconId,
        child: ListTile(
          autofocus: autofocus,
          title: Text(startingPoint.name),
          onTap: () async {
            final configuration = await ref.read(
              gameConfigurationProvider(database).future,
            );
            final players = options.players[configuration.uuid] ?? [];
            final player = players.firstWhere(
              (p) => p.startingPointId == startingPoint.id,
              orElse: () => GamePlayer(
                id: newId(),
                startingPointId: startingPoint.id,
                roomId: startingPoint.roomId,
                worldFlagValues: {},
              ),
            );
            final worldFlags = await ref.read(
              startingPointWorldFlagValuesProvider((
                database: database,
                startingPoint: startingPoint,
              )).future,
            );
            for (final worldFlagValue in worldFlags) {
              player.worldFlagValues.putIfAbsent(
                worldFlagValue.worldFlagId,
                () => worldFlagValue.value,
              );
            }
            await options.savePlayer(database, player);
            onDone(player);
          },
        ),
      ),
      defaultValue: const PlayerOptions(players: {}),
      error: ErrorListTile.withPositional,
    );
  }
}
