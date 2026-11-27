import 'package:backstreets_widgets/extensions.dart';
import 'package:backstreets_widgets/screens.dart';
import 'package:backstreets_widgets/widgets.dart';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ifb/database/database.dart';
import 'package:ifb/performable_actions/delete_action.dart';
import 'package:ifb/providers.dart';
import 'package:ifb/screens/select_world_flag.dart';
import 'package:ifb/src/world_flag_operator.dart';
import 'package:ifb/widgets/alert_text.dart';
import 'package:ifb/widgets/async_value_builder.dart';
import 'package:ifb/widgets/performable_actions_button.dart';
import 'package:ifb/widgets/room_action_effect_operator_button.dart';
import 'package:ifb/widgets/room_action_effect_value_button.dart';
import 'package:ifb/widgets/table_builder.dart';
import 'package:ifb/widgets/world_flag_button.dart';
import 'package:material_ui/material_ui.dart';

/// A screen for editing [roomAction] effects.
class EditRoomActionEffects extends ConsumerWidget {
  /// Create an instance.
  const EditRoomActionEffects({
    required this.database,
    required this.roomAction,
    super.key,
  });

  /// The database to use.
  final GameDatabase database;

  /// The action to edit effects for.
  final RoomAction roomAction;

  /// Build the widget.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = roomActionEffectsProvider((
      database: database,
      action: roomAction,
    ));
    final value = ref.watch(provider);
    return CommonShortcuts(
      cancelCallback: context.pop,
      newCallback: () => _newEffect(ref),
      child: SimpleScaffold(
        title: 'Edit Effects',
        body: AsyncValueBuilder.withDefaultValue(
          value: value,
          builder: (effects) {
            if (effects.isEmpty) {
              return AlertText(text: '${roomAction.name} has no effects.');
            }
            final queries = effects
                .map(
                  (effect) => database.managers.roomActionEffects.filter(
                    (f) => f.id.equals(effect.id),
                  ),
                )
                .toList();
            final actions = effects
                .map(
                  (effect) => PerformableActionsContext.fromActions([
                    DeleteAction(() async {
                      await database.managers.roomActionEffects
                          .filter((f) => f.id.equals(effect.id))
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
                        worldFlagId: effects[rowIndex].worldFlagId,
                        onChanged: (value) async {
                          await queries[rowIndex].update(
                            (o) => o(
                              worldFlagId: Value(value.id),
                              operator: const Value(WorldFlagOperator.absolute),
                              value: const Value(null),
                            ),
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
                    final effect = effects[rowIndex];
                    return TableCell(
                      child: CallbackShortcuts(
                        bindings: actions[rowIndex].bindings,
                        child: RoomActionEffectOperatorButton(
                          database: database,
                          effect: effect,
                        ),
                      ),
                    );
                  },
                ),
                TableBuilderColumn(
                  header: 'Value',
                  cellBuilder: (rowIndex, focusNode) {
                    final effect = effects[rowIndex];
                    return TableCell(
                      child: CallbackShortcuts(
                        bindings: actions[rowIndex].bindings,
                        child: RoomActionEffectValueButton(
                          database: database,
                          effect: effect,
                          focusNode: focusNode,
                        ),
                      ),
                    );
                  },
                ),
                TableBuilderColumn(
                  header: 'More Actions',
                  cellBuilder: (rowIndex, focusNode) => TableCell(
                    child: PerformableActionsButton(
                      actions: actions[rowIndex].actions,
                      focusNode: focusNode,
                    ),
                  ),
                ),
              ],
              rowCount: effects.length,
            );
          },
          defaultValue: <RoomActionEffect>[],
        ),
        floatingActionButton: NewButton(
          onPressed: () => _newEffect(ref),
          tooltip: 'New Effect',
        ),
      ),
    );
  }

  /// Create a new effect.
  Future<void> _newEffect(WidgetRef ref) => ref.context.pushWidgetBuilder(
    (_) => SelectWorldFlag(
      database: database,
      onDone: (value) async {
        await database.managers.roomActionEffects.create(
          (o) => o(roomActionId: roomAction.id, worldFlagId: value.id),
        );
        ref.invalidate(
          roomActionEffectsProvider((database: database, action: roomAction)),
        );
      },
    ),
  );
}
