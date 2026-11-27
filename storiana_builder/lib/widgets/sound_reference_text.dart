import 'package:backstreets_widgets/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storiana_backend/database.dart';
import 'package:storiana_backend/providers.dart';
import 'package:storiana_backend/widgets.dart';

/// A [Text] widget which shows the path of a [SoundReference] by its [id].
class SoundReferenceText extends ConsumerWidget {
  /// Create an instance.
  const SoundReferenceText({
    required this.database,
    required this.id,
    super.key,
  });

  /// The database to use.
  final GameDatabase database;

  /// The ID of the [SoundReference] to use.
  final int id;

  /// Build the widget.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = soundReferenceProvider((database: database, id: id));
    final value = ref.watch(provider);
    return AsyncValueBuilder(
      value: value,
      builder: (data) {
        final soundCollection = data.soundCollection;
        final soundData = data.soundData;
        final reference = data.reference;
        final volume = (reference.volume * 100).round();
        return Text('${soundCollection.name}/${soundData.name} ($volume%)');
      },
      error: ErrorListTile.withPositional,
    );
  }
}
