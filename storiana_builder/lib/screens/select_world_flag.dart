import 'package:backstreets_widgets/extensions.dart';
import 'package:backstreets_widgets/screens.dart';
import 'package:backstreets_widgets/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storiana_backend/database.dart';
import 'package:storiana_backend/providers.dart';
import 'package:storiana_backend/widgets.dart';

/// A screen for selecting a new [WorldFlag].
class SelectWorldFlag extends ConsumerStatefulWidget {
  /// Create an instance.
  const SelectWorldFlag({
    required this.database,
    required this.onDone,
    this.worldFlagId,
    super.key,
  });

  /// The database to use.
  final GameDatabase database;

  /// The function to call when [worldFlagId] changes.
  final ValueChanged<WorldFlag> onDone;

  /// The ID of the current world flag.
  final int? worldFlagId;

  /// Create state for this widget.
  @override
  SelectWorldFlagState createState() => SelectWorldFlagState();
}

/// State for [SelectWorldFlag].
class SelectWorldFlagState extends ConsumerState<SelectWorldFlag> {
  /// The ID's of zones to select flags from.
  List<int?>? _zones;

  /// Build a widget.
  @override
  Widget build(BuildContext context) {
    final id = widget.worldFlagId;
    if (id == null) {
      return _getWidget(null);
    }
    final value = ref.watch(
      worldFlagProvider((database: widget.database, id: id)),
    );
    return AsyncValueBuilder(
      value: value,
      builder: _getWidget,
      error: ErrorScreen.withPositional,
      loading: LoadingScreen.new,
    );
  }

  /// Get the actual widget.
  Widget _getWidget(WorldFlag? worldFlag) {
    final zones = _zones;
    if (zones == null) {
      final value = ref.watch(zonesProvider(widget.database));
      return Cancel(
        child: SimpleScaffold(
          title: 'Select Zone',
          body: AsyncValueBuilder(
            value: value,
            builder: (zones) {
              if (zones.isEmpty) {
                return const AlertText(
                  text: 'There are no zones to choose from.',
                );
              }
              return ListView(
                shrinkWrap: true,
                children: [
                  ListTile(
                    autofocus: true,
                    selected: worldFlag != null && worldFlag.zoneId == null,
                    title: const Text('<Unassigned>'),
                    onTap: () => setState(() => _zones = [null]),
                  ),
                  for (final zone in zones)
                    PlaySoundReferenceSemantics(
                      database: widget.database,
                      looping: true,
                      soundId: zone.musicId,
                      child: ListTile(
                        title: Text(zone.name),
                        selected: worldFlag?.zoneId == zone.id,
                        onTap: () => setState(() => _zones = [zone.id]),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      );
    }
    final provider = worldFlagsProvider(widget.database);
    final value = ref.watch(provider);
    return Cancel(
      child: SimpleScaffold(
        title: 'Select Flag',
        body: AsyncValueBuilder(
          value: value,
          builder: (data) {
            final flags = data
                .where((flag) => zones.contains(flag.zoneId))
                .toList();
            return ListView.builder(
              itemBuilder: (context, index) {
                final flag = flags[index];
                return ListTile(
                  autofocus: index == 0,
                  selected: worldFlag?.id == flag.id,
                  title: Text(flag.name),
                  onTap: () {
                    context.pop();
                    widget.onDone(flag);
                  },
                );
              },
              itemCount: flags.length,
              shrinkWrap: true,
            );
          },
        ),
      ),
    );
  }
}
