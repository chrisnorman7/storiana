import 'package:backstreets_widgets/extensions.dart';
import 'package:backstreets_widgets/widgets.dart';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:recase/recase.dart';
import 'package:storiana_backend/database.dart';
import 'package:storiana_backend/enums.dart';
import 'package:storiana_backend/providers.dart';
import 'package:storiana_backend/widgets.dart';
import 'package:storiana_builder/widgets/error_button.dart';

/// A [TextButton] which allows changing the operator of [effect].
class RoomActionEffectOperatorButton extends ConsumerWidget {
  /// Create an instance.
  const RoomActionEffectOperatorButton({
    required this.database,
    required this.effect,
    this.focusNode,
    super.key,
  });

  /// The database to use.
  final GameDatabase database;

  /// The effect to use.
  final RoomActionEffect effect;

  /// The focus node to use.
  final FocusNode? focusNode;

  /// Build the widget.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final query = database.managers.roomActionEffects.filter(
      (f) => f.id.equals(effect.id),
    );
    final value = ref.watch(
      worldFlagProvider((database: database, id: effect.worldFlagId)),
    );
    return AsyncValueBuilder(
      value: value,
      builder: (worldFlag) {
        final operators = <WorldFlagOperator>[
          WorldFlagOperator.absolute,
          if (worldFlag.stateNames.isEmpty) WorldFlagOperator.add,
          WorldFlagOperator.random,
        ];
        return PerformableActionsBuilder(
          actions: operators
              .map(
                (operator) => PerformableAction(
                  name: operator.name.sentenceCase,
                  checked: effect.operator == operator,
                  invoke: () async {
                    await query.update((o) => o(operator: Value(operator)));
                    final action = await ref.read(
                      roomActionProvider((
                        database: database,
                        id: effect.roomActionId,
                      )).future,
                    );
                    ref.invalidate(
                      roomActionEffectsProvider((
                        database: database,
                        action: action,
                      )),
                    );
                  },
                ),
              )
              .toList(),
          builder: (builderContext, controller) => TextButton(
            onPressed: controller.toggle,
            focusNode: focusNode,
            child: Text(effect.operator.name.sentenceCase),
          ),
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
