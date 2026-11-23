import 'package:backstreets_widgets/widgets.dart';
import 'package:flutter_audio_games/flutter_audio_games.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storiana_backend/database.dart';
import 'package:storiana_backend/providers.dart';
import 'package:storiana_backend/storiana_backend.dart';
import 'package:storiana_backend/widgets.dart';

/// A [PlaySoundSemantics] which loads a sound from the [database] with ID
/// [soundId].
class PlaySoundReferenceSemantics extends ConsumerWidget {
  /// Create an instance.
  const PlaySoundReferenceSemantics({
    required this.database,
    required this.child,
    this.soundId,
    this.looping = false,
    this.error = ErrorListView.withPositional,
    super.key,
  });

  /// The database to use.
  final GameDatabase database;

  /// The widget below this widget in the tree.
  final Widget child;

  /// the ID of the [SoundReference] to use.
  ///
  /// If [soundId] is `null`, no [PlaySoundSemantics] widget will be built.
  final int? soundId;

  /// Whether the sound should loop.
  final bool looping;

  /// The function to call to build an error widget.
  final Widget Function(Object error, StackTrace stackTrace) error;

  /// Build the widget.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = soundId;
    if (id == null) {
      return child;
    }
    final value = ref.watch(
      soundReferenceProvider((database: database, id: id)),
    );
    return AsyncValueBuilder(
      value: value,
      builder: (data) {
        final soundReference = data.reference;
        final soundData = data.soundData;
        return PlaySoundSemantics(
          key: ValueKey(database),
          sound: SoundFromDatabase(
            database: database,
            id: soundData.id,
            destroy: false,
            volume: soundReference.volume,
            looping: looping,
          ),
          child: child,
        );
      },
      error: error,
      loading: () => child,
    );
  }
}
