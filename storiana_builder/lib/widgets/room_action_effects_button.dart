import 'package:backstreets_widgets/extensions.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storiana_backend/database.dart';
import 'package:storiana_backend/providers.dart';
import 'package:storiana_backend/widgets.dart';
import 'package:storiana_builder/screens/edit_room_action_effects.dart';
import 'package:storiana_builder/widgets/error_button.dart';

/// A [TextButton] which shows effects for [roomAction].
class RoomActionEffectsButton extends ConsumerWidget {
  /// Create an instance.
  const RoomActionEffectsButton({
    required this.database,
    required this.roomAction,
    this.focusNode,
    super.key,
  });

  /// The database to use.
  final GameDatabase database;

  /// The room action whose effects will be shown.
  final RoomAction roomAction;

  /// The focus node to use.
  final FocusNode? focusNode;

  /// Build the widget.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(
      roomActionEffectsProvider((database: database, action: roomAction)),
    );
    return AsyncValueBuilder(
      value: value,
      builder: (effects) => TextButton(
        focusNode: focusNode,
        onPressed: () => onPressed(context),
        child: Text('Effects (${effects.length})'),
      ),
      error: (error, stackTrace) => ErrorButton(
        error: error,
        stackTrace: stackTrace,
        focusNode: focusNode,
      ),
      loading: () => TextButton(
        onPressed: () => onPressed(context),
        focusNode: focusNode,
        child: const Text('Effects'),
      ),
    );
  }

  /// The function to call when the button is pressed.
  Future<void> onPressed(BuildContext context) => context.pushWidgetBuilder(
    (_) => EditRoomActionEffects(database: database, roomAction: roomAction),
  );
}
