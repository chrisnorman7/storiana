import 'package:backstreets_widgets/extensions.dart';
import 'package:backstreets_widgets/screens.dart';
import 'package:backstreets_widgets/widgets.dart';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:recase/recase.dart';
import 'package:storiana_backend/database.dart';
import 'package:storiana_backend/enums.dart';
import 'package:storiana_backend/providers.dart';
import 'package:storiana_backend/widgets.dart';
import 'package:storiana_builder/performable_actions/delete_action.dart';
import 'package:storiana_builder/screens/select_world_flag.dart';
import 'package:storiana_builder/widgets/performable_actions_button.dart';
import 'package:storiana_builder/widgets/room_action_condition_value_button.dart';
import 'package:storiana_builder/widgets/world_flag_button.dart';

/// A screen for editing [roomAction] conditions.
class EditRoomActionConditions extends ConsumerWidget {
  /// Create an instance.
  const EditRoomActionConditions({
    required this.database,
    required this.roomAction,
    super.key,
  });

  /// The database to work with.
  final GameDatabase database;

  /// The room action whose conditions will be shown.
  final RoomAction roomAction;

  /// Build the widget.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = roomActionConditionsProvider((
      database: database,
      action: roomAction,
    ));
    final value = ref.watch(provider);
    return CommonShortcuts(
      cancelCallback: context.pop,
      newCallback: () => _newCondition(ref),
      child: SimpleScaffold(
        title: 'Conditions',
        body: AsyncValueBuilder.withDefaultValue(
          value: value,
          builder: (conditions) {
            if (conditions.isEmpty) {
              return AlertText(text: '${roomAction.name} has no conditions.');
            }
            final queries = conditions
                .map(
                  (condition) => database.managers.roomActionConditions.filter(
                    (f) => f.id.equals(condition.id),
                  ),
                )
                .toList();
            final actions = conditions
                .map(
                  (condition) => PerformableActionsContext.fromActions([
                    DeleteAction(() async {
                      await database.managers.roomActionConditions
                          .filter((f) => f.id.equals(condition.id))
                          .delete();
                      ref.invalidate(provider);
                    }),
                  ]),
                )
                .toList();
            return TableBuilder(
              columns: [
                TableBuilderColumn(
                  header: 'Flag',
                  cellBuilder: (rowIndex, focusNode) => TableCell(
                    child: CallbackShortcuts(
                      bindings: actions[rowIndex].bindings,
                      child: WorldFlagButton(
                        database: database,
                        worldFlagId: conditions[rowIndex].worldFlagId,
                        onChanged: (value) async {
                          await queries[rowIndex].update(
                            (o) => o(worldFlagId: Value(value.id)),
                          );
                          ref.invalidate(provider);
                        },
                        autofocus: rowIndex == 0,
                        focusNode: focusNode,
                      ),
                    ),
                  ),
                ),
                TableBuilderColumn(
                  header: 'Operator',
                  cellBuilder: (rowIndex, focusNode) {
                    final condition = conditions[rowIndex];
                    return TableCell(
                      child: CallbackShortcuts(
                        bindings: actions[rowIndex].bindings,
                        child: PerformableActionsBuilder(
                          actions: LogicalOperator.values
                              .map(
                                (operator) => PerformableAction(
                                  name: operator.name.sentenceCase,
                                  checked:
                                      condition.logicalOperator == operator,
                                  invoke: () async {
                                    await queries[rowIndex].update(
                                      (o) =>
                                          o(logicalOperator: Value(operator)),
                                    );
                                    ref.invalidate(provider);
                                  },
                                ),
                              )
                              .toList(),
                          builder: (builderContext, controller) => TextButton(
                            onPressed: controller.toggle,
                            focusNode: focusNode,
                            child: Text(
                              condition.logicalOperator.name.sentenceCase,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
                TableBuilderColumn(
                  header: 'Value',
                  cellBuilder: (rowIndex, focusNode) => TableCell(
                    child: CallbackShortcuts(
                      bindings: actions[rowIndex].bindings,
                      child: RoomActionConditionValueButton(
                        database: database,
                        condition: conditions[rowIndex],
                        focusNode: focusNode,
                      ),
                    ),
                  ),
                ),
                TableBuilderColumn(
                  header: 'More Actions',
                  cellBuilder: (rowIndex, focusNode) => TableCell(
                    child: PerformableActionsButton(
                      actions: actions[rowIndex].actions,
                    ),
                  ),
                ),
              ],
              rowCount: conditions.length,
            );
          },
          defaultValue: <RoomActionCondition>[],
        ),
        floatingActionButton: NewButton(
          onPressed: () => _newCondition(ref),
          tooltip: 'New condition',
        ),
      ),
    );
  }

  /// Create a new condition.
  Future<void> _newCondition(WidgetRef ref) => ref.context.pushWidgetBuilder(
    (_) => SelectWorldFlag(
      database: database,
      onDone: (value) async {
        await database.managers.roomActionConditions.create(
          (o) => o(roomActionId: roomAction.id, worldFlagId: value.id),
        );
        ref.invalidate(
          roomActionConditionsProvider((
            database: database,
            action: roomAction,
          )),
        );
      },
    ),
  );
}
