import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storiana_backend/database.dart';
import 'package:storiana_backend/providers.dart';
import 'package:storiana_backend/widgets.dart';
import 'package:storiana_builder/widgets/error_button.dart';
import 'package:storiana_builder/widgets/world_flag_value_button.dart';

/// A [WorldFlagValueButton] which can edit the value of [condition].
class RoomActionConditionValueButton extends ConsumerWidget {
  /// Create an instance.
  const RoomActionConditionValueButton({
    required this.database,
    required this.condition,
    this.focusNode,
    super.key,
  });

  /// The database to use.
  final GameDatabase database;

  /// The condition to use.
  final RoomActionCondition condition;

  /// The focus node to use.
  final FocusNode? focusNode;

  /// Build the widget.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(
      worldFlagProvider((database: database, id: condition.worldFlagId)),
    );
    return AsyncValueBuilder(
      value: value,
      builder: (worldFlag) {
        final value = condition.value;
        return WorldFlagValueButton(
          worldFlag: worldFlag,
          value: value,
          onChanged: (value) async {
            await database.managers.roomActionEffects
                .filter((f) => f.id.equals(condition.id))
                .update(
                  (o) => o(
                    value: Value(
                      value == worldFlag.defaultValue ? null : value,
                    ),
                  ),
                );
            final action = await ref.read(
              roomActionProvider((
                database: database,
                id: condition.roomActionId,
              )).future,
            );
            ref.invalidate(
              roomActionEffectsProvider((database: database, action: action)),
            );
          },
          focusNode: focusNode,
        );
      },
      error: (error, stackTrace) => ErrorButton(
        error: error,
        stackTrace: stackTrace,
        focusNode: focusNode,
      ),
    );
  }
}
