import 'package:backstreets_widgets/extensions.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storiana_backend/database.dart';
import 'package:storiana_backend/providers.dart';
import 'package:storiana_backend/widgets.dart';
import 'package:storiana_builder/screens/edit_zone.dart';
import 'package:storiana_builder/widgets/error_button.dart';

/// A [TextButton] which shows rooms for [zone].
class RoomsButton extends ConsumerWidget {
  /// Create an instance.
  const RoomsButton({
    required this.database,
    required this.zone,
    this.autofocus = false,
    this.focusNode,
    super.key,
  });

  /// The database to use.
  final GameDatabase database;

  /// The zone to work with.
  final Zone zone;

  /// Whether the [TextButton] will be autofocused.
  final bool autofocus;

  /// The focus node to use.
  final FocusNode? focusNode;

  /// Build the widget.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(roomsProvider((database: database, zone: zone)));
    return AsyncValueBuilder(
      value: value,
      builder: (rooms) => TextButton(
        onPressed: () => context.pushWidgetBuilder(
          (_) => EditZone(database: database, zone: zone),
        ),
        autofocus: autofocus,
        focusNode: focusNode,
        child: Text('Rooms ${rooms.length}'),
      ),
      error: (error, stackTrace) => ErrorButton(
        error: error,
        stackTrace: stackTrace,
        autofocus: autofocus,
        focusNode: focusNode,
      ),
      loading: () => TextButton(
        onPressed: () => context.pushWidgetBuilder(
          (_) => EditZone(database: database, zone: zone),
        ),
        autofocus: autofocus,
        focusNode: focusNode,
        child: const Text('Rooms'),
      ),
    );
  }
}
