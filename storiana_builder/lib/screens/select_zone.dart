import 'package:backstreets_widgets/extensions.dart';
import 'package:backstreets_widgets/screens.dart';
import 'package:backstreets_widgets/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storiana_backend/database.dart';
import 'package:storiana_backend/providers.dart';
import 'package:storiana_backend/widgets.dart';
import 'package:storiana_builder/widgets/sound_reference_text.dart';

/// A screen for selecting a new [Zone].
class SelectZone extends ConsumerWidget {
  /// Create an instance.
  const SelectZone({
    required this.database,
    required this.onChanged,
    this.zoneId,
    this.title = 'Select Zone',
    super.key,
  });

  /// The database to use.
  final GameDatabase database;

  /// The function to call when a new zone is selected.
  final ValueChanged<Zone> onChanged;

  /// The ID of the current zone.
  final int? zoneId;

  /// The title for the resulting [SimpleScaffold].
  final String title;

  /// Build the widget.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = zonesProvider(database);
    final value = ref.watch(provider);
    return Cancel(
      child: SimpleScaffold(
        title: title,
        body: AsyncValueBuilder(
          value: value,
          builder: (zones) {
            if (zones.isEmpty) {
              return const AlertText(
                text: 'There are no zones to display somehow.',
              );
            }
            return ListView.builder(
              itemBuilder: (context, index) {
                final zone = zones[index];
                final musicId = zone.musicId;
                return PlaySoundReferenceSemantics(
                  database: database,
                  error: ErrorListTile.withPositional,
                  looping: true,
                  soundId: musicId,
                  child: ListTile(
                    autofocus: index == 0,
                    selected: zone.id == zoneId,
                    title: Text(zone.name),
                    subtitle: musicId == null
                        ? null
                        : SoundReferenceText(database: database, id: musicId),
                    onTap: () {
                      context.pop();
                      onChanged(zone);
                    },
                  ),
                );
              },
              itemCount: zones.length,
              shrinkWrap: true,
            );
          },
        ),
      ),
    );
  }
}
