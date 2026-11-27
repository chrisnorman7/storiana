import 'package:backstreets_widgets/extensions.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storiana_backend/database.dart';
import 'package:storiana_backend/providers.dart';
import 'package:storiana_backend/widgets.dart';
import 'package:storiana_builder/screens/select_world_flag.dart';
import 'package:storiana_builder/widgets/error_button.dart';

/// A [TextButton] to choose a new [WorldFlag].
class WorldFlagButton extends ConsumerWidget {
  /// Create an instance.
  const WorldFlagButton({
    required this.database,
    required this.worldFlagId,
    required this.onChanged,
    this.autofocus = false,
    this.focusNode,
    super.key,
  });

  /// The database to use.
  final GameDatabase database;

  /// The ID of the [WorldFlag] to show.
  final int worldFlagId;

  /// The function to call when [worldFlagId] changes.
  final ValueChanged<WorldFlag> onChanged;

  /// Whether the [TextButton] should be autofocused.
  final bool autofocus;

  /// The focus node to use.
  final FocusNode? focusNode;

  /// Build the widget.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(
      worldFlagProvider((database: database, id: worldFlagId)),
    );
    return AsyncValueBuilder(
      value: value,
      builder: (flag) => TextButton(
        onPressed: () => context.pushWidgetBuilder(
          (_) => SelectWorldFlag(
            database: database,
            onDone: onChanged,
            worldFlagId: worldFlagId,
          ),
        ),
        focusNode: focusNode,
        autofocus: autofocus,
        child: Text(flag.name),
      ),
      error: (error, stackTrace) => ErrorButton(
        error: error,
        stackTrace: stackTrace,
        focusNode: focusNode,
      ),
      loading: () => TextButton(
        onPressed: () => context.pushWidgetBuilder(
          (_) => SelectWorldFlag(
            database: database,
            onDone: onChanged,
            worldFlagId: worldFlagId,
          ),
        ),
        autofocus: autofocus,
        focusNode: focusNode,
        child: const CircularProgressIndicator(),
      ),
    );
  }
}
