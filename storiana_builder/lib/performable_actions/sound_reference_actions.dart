import 'package:backstreets_widgets/shortcuts.dart';
import 'package:backstreets_widgets/widgets.dart';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storiana_backend/database.dart';
import 'package:storiana_backend/providers.dart';
import 'package:storiana_builder/constants.dart';
import 'package:storiana_builder/performable_actions/delete_action.dart';

/// Provides [actions] for deleting and changing the volume of [soundReference].
class SoundReferenceActions {
  /// Create an instance.
  const SoundReferenceActions({
    required this.ref,
    required this.database,
    required this.soundReference,
    required this.onChanged,
    this.volumeAdjust = 0.1,
  });

  /// The widget ref to use.
  final WidgetRef ref;

  /// The database to work with.
  final GameDatabase database;

  /// The sound reference to work with.
  final SoundReference soundReference;

  /// The function to call when [soundReference] changes.
  final ValueChanged<SoundReference?> onChanged;

  /// The amount to adjust the volume by.
  final double volumeAdjust;

  /// Get the actions to use.
  List<PerformableAction> get actions {
    final provider = soundReferenceProvider((
      database: database,
      id: soundReference.id,
    ));
    final query = database.managers.soundReferences.filter(
      (f) => f.id.equals(soundReference.id),
    );
    return [
      PerformableAction(
        name: 'Reduce Volume',
        activator: moveDownShortcut,
        invoke: () async {
          await query.update(
            (o) => o(
              volume: Value(
                (soundReference.volume - volumeAdjust).clamp(
                  minVolume,
                  maxVolume,
                ),
              ),
            ),
          );
          final replacement = await query.getSingle();
          onChanged(replacement);
          ref.invalidate(provider);
        },
      ),
      PerformableAction(
        name: 'Increase Volume',
        activator: moveUpShortcut,
        invoke: () async {
          await query.update(
            (o) => o(
              volume: Value(
                (soundReference.volume + volumeAdjust).clamp(
                  minVolume,
                  maxVolume,
                ),
              ),
            ),
          );
          final replacement = await query.getSingle();
          onChanged(replacement);
          ref.invalidate(provider);
        },
      ),
      DeleteAction(() async {
        await query.delete();
        onChanged(null);
      }),
    ];
  }
}
