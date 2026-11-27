import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ifb/database/database.dart';
import 'package:ifb/providers.dart';
import 'package:ifb/widgets/alert_text.dart';
import 'package:ifb/widgets/async_value_builder.dart';
import 'package:material_ui/material_ui.dart';

/// The tab for showing starting point values for a particular starting point.
class StartingPointWorldFlagValuesTab extends ConsumerWidget {
  /// Create an instance.
  const StartingPointWorldFlagValuesTab({
    required this.database,
    required this.startingPointId,
    super.key,
  });

  /// The database to use.
  final GameDatabase database;

  /// The ID of the starting point to use.
  final int startingPointId;

  /// Build the widget.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = worldFlagsProvider(database);
    final value = ref.watch(provider);
    return AsyncValueBuilder(
      value: value,
      builder: (worldFlags) {
        if (worldFlags.isEmpty) {
          return const AlertText(text: 'No world flags have been created yet.');
        }
        return ListView.builder(
          itemBuilder: (context, index) {
            final flag = worldFlags[index];
            return ListTile(
              autofocus: index == 0,
              title: Text(flag.name),
              subtitle: Text(
                flag.stateNames.isEmpty
                    ? '${flag.defaultValue}'
                    : flag.stateNames[flag.defaultValue],
              ),
              onTap: () {},
            );
          },
          itemCount: worldFlags.length,
          shrinkWrap: true,
        );
      },
    );
  }
}
