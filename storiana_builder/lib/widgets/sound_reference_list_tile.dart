import 'package:backstreets_widgets/extensions.dart';
import 'package:backstreets_widgets/widgets.dart';
import 'package:drift/drift.dart';
import 'package:flutter_audio_games/flutter_audio_games.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storiana_backend/storiana_backend.dart';
import 'package:storiana_builder/performable_actions/sound_reference_actions.dart';
import 'package:storiana_builder/screens/select_sound_data.dart';
import 'package:storiana_builder/widgets/sound_reference_text.dart';

/// A [ListTile] for editing sound references.
class SoundReferenceListTile extends ConsumerWidget {
  /// Create an instance.
  const SoundReferenceListTile({
    required this.database,
    required this.onChanged,
    required this.newRecordingName,
    this.soundReferenceId,
    this.title = 'Sound',
    this.autofocus = false,
    this.looping = false,
    super.key,
  });

  /// The database to use.
  final GameDatabase database;

  /// The function to call when the sound changes.
  final ValueChanged<SoundReference?> onChanged;

  /// The name for any recorded sound.
  final String newRecordingName;

  /// The ID of the sound reference to use.
  final int? soundReferenceId;

  /// The title of the [ListTile].
  final String title;

  /// Whether the [ListTile] should be autofocused.
  final bool autofocus;

  /// Whether the sound should loop.
  final bool looping;

  /// Build the widget.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = soundReferenceId;
    if (id == null) {
      return ListTile(
        autofocus: autofocus,
        title: Text(title),
        subtitle: const Text('Not set'),
        onTap: () => context.pushWidgetBuilder(
          (_) => SelectSoundData(
            database: database,
            onChanged: (value) async {
              final reference = await database.managers.soundReferences
                  .createReturning((o) => o(soundDataId: value.id));
              onChanged(reference);
            },
            newRecordingName: newRecordingName,
            soundDataId: null,
            looping: looping,
          ),
        ),
      );
    }
    final provider = soundReferenceProvider((database: database, id: id));
    final value = ref.watch(provider);
    return AsyncValueBuilder(
      value: value,
      builder: (data) {
        final query = database.managers.soundReferences.filter(
          (f) => f.id.equals(data.reference.id),
        );
        return PlaySoundReferenceSemantics(
          database: database,
          error: ErrorListTile.withPositional,
          looping: looping,
          soundId: id,
          child: Builder(
            builder: (playSoundSemanticsContext) {
              final state = playSoundSemanticsContext
                  .findAncestorStateOfType<PlaySoundSemanticsState>();
              return PerformableActionsListTile(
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
                autofocus: autofocus,
                title: Text(title),
                subtitle: SoundReferenceText(database: database, id: id),
                onTap: () => context.pushWidgetBuilder(
                  (_) => SelectSoundData(
                    database: database,
                    onChanged: (value) async {
                      await query.update(
                        (o) => o(soundDataId: Value(value.id)),
                      );
                      final replacement = await query.getSingle();
                      onChanged(replacement);
                      ref.invalidate(provider);
                    },
                    newRecordingName: newRecordingName,
                    looping: looping,
                    soundDataId: data.soundData.id,
                  ),
                ),
              );
            },
          ),
        );
      },
      error: ErrorListTile.withPositional,
    );
  }
}
