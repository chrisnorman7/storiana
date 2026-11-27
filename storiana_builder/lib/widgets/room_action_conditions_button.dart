import 'package:backstreets_widgets/extensions.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storiana_backend/database.dart';
import 'package:storiana_backend/providers.dart';
import 'package:storiana_backend/widgets.dart';
import 'package:storiana_builder/screens/edit_room_action_conditions.dart';
import 'package:storiana_builder/widgets/error_button.dart';

/// A [TextButton] which shows conditions for [roomAction].
class RoomActionConditionsButton extends ConsumerWidget {
  /// Create an instance.
  const RoomActionConditionsButton({
    required this.database,
    required this.roomAction,
    this.focusNode,
    super.key,
  });

  /// The database to work with.
  final GameDatabase database;

  /// The room action whose conditions will be shown.
  final RoomAction roomAction;

  /// The focus node to use.
  final FocusNode? focusNode;

  /// Build the widget.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(
      roomActionConditionsProvider((database: database, action: roomAction)),
    );
    return AsyncValueBuilder.withDefaultValue(
      value: value,
      builder: (conditions) {
        if (conditions.isEmpty) {
          return TextButton(
            onPressed: () => context.pushWidgetBuilder(
              (_) => EditRoomActionConditions(
                database: database,
                roomAction: roomAction,
              ),
            ),
            focusNode: focusNode,
            child: const Text('Conditions'),
          );
        }
        return TextButton(
          onPressed: () => context.pushWidgetBuilder(
            (_) => EditRoomActionConditions(
              database: database,
              roomAction: roomAction,
            ),
          ),
          focusNode: focusNode,
          child: Text('Conditions (${conditions.length})'),
        );
      },
      defaultValue: <RoomActionCondition>[],
      error: (error, stackTrace) => ErrorButton(
        error: error,
        stackTrace: stackTrace,
        focusNode: focusNode,
      ),
    );
  }
}
