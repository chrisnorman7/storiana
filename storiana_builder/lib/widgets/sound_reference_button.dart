import 'package:backstreets_widgets/extensions.dart';
import 'package:backstreets_widgets/widgets.dart';
import 'package:drift/drift.dart' hide Column;
import 'package:flutter_audio_games/flutter_audio_games.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storiana_backend/database.dart';
import 'package:storiana_backend/providers.dart';
import 'package:storiana_backend/storiana_backend.dart';
import 'package:storiana_backend/widgets.dart';
import 'package:storiana_builder/performable_actions/sound_reference_actions.dart';
import 'package:storiana_builder/screens/select_sound_data.dart';
import 'package:storiana_builder/widgets/sound_reference_text.dart';

/// A [TextButton] which allows creating or editing a [SoundReference].
class SoundReferenceButton extends ConsumerWidget {
  /// Create an instance.
  const SoundReferenceButton({
    required this.database,
    required this.onChanged,
    required this.newRecordingName,
    this.soundReferenceId,
    this.newSoundTitle = '<Not Set>',
    this.looping = false,
    this.focusNode,
    super.key,
  });

  /// The database to use.
  final GameDatabase database;

  /// The function to call when the [SoundReference] changes.
  final ValueChanged<SoundReference?> onChanged;

  /// The name for new recordings.
  final String newRecordingName;

  /// The ID of the current [SoundReference].
  final int? soundReferenceId;

  /// The text to show when no sound has yet been created.
  final String newSoundTitle;

  /// Whether the sound should loop.
  final bool looping;

  /// The focus node to use.
  final FocusNode? focusNode;

  /// Build the widget.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = soundReferenceId;
    if (id == null) {
      return TextButton(
        focusNode: focusNode,
        onPressed: () => context.pushWidgetBuilder(
          (_) => SelectSoundData(
            database: database,
            onChanged: (value) async {
              final soundReference = await database.managers.soundReferences
                  .createReturning((o) => o(soundDataId: value.id));
              onChanged(soundReference);
            },
            newRecordingName: newRecordingName,
          ),
        ),
        child: Text(newSoundTitle),
      );
    }
    final query = database.managers.soundReferences.filter(
      (f) => f.id.equals(id),
    );
    final provider = soundReferenceProvider((database: database, id: id));
    final value = ref.watch(provider);
    return AsyncValueBuilder(
      value: value,
      builder: (data) => PlaySoundSemantics(
        sound: SoundFromDatabase(
          database: database,
          id: data.soundData.id,
          destroy: false,
          looping: looping,
          volume: data.reference.volume,
        ),
        child: Builder(
          builder: (playSoundSemanticsContext) {
            final state = playSoundSemanticsContext
                .findAncestorStateOfType<PlaySoundSemanticsState>();
            return PerformableActionsBuilder(
              actions: SoundReferenceActions(
                ref: ref,
                database: database,
                soundReference: data.reference,
                onChanged: (value) {
                  if (value != null) {
                    state?.handle?.volume.value = value.volume;
                  }
                  onChanged(value);
                },
              ).actions,
              builder: (builderContext, controller) => Column(
                children: [
                  TextButton(
                    focusNode: focusNode,
                    onPressed: () => context.pushWidgetBuilder(
                      (_) => SelectSoundData(
                        database: database,
                        onChanged: (value) async {
                          await query.update(
                            (o) => o(soundDataId: Value(value.id)),
                          );
                          final replacement = await query.getSingle();
                          onChanged(replacement);
                        },
                        newRecordingName: newRecordingName,
                        soundDataId: data.soundData.id,
                      ),
                    ),
                    child: SoundReferenceText(database: database, id: id),
                  ),
                  IconButton(
                    onPressed: controller.toggle,
                    icon: const Icon(Icons.more_vert),
                    tooltip: 'More actions',
                  ),
                ],
              ),
            );
          },
        ),
      ),
      error: (error, stackTrace) => AlertText(text: '$error\n$stackTrace'),
    );
  }
}
