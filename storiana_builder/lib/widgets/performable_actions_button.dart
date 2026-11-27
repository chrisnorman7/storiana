import 'package:backstreets_widgets/extensions.dart';
import 'package:backstreets_widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// A popup button which will show [actions].
class PerformableActionsButton extends StatelessWidget {
  /// Create an instance.
  const PerformableActionsButton({
    required this.actions,
    this.tooltip = 'More options',
    this.focusNode,
    super.key,
  });

  /// The actions to use.
  final List<PerformableAction> actions;

  /// The tooltip to use.
  final String tooltip;

  /// The focus node to use.
  final FocusNode? focusNode;

  /// Build the widget.
  @override
  Widget build(BuildContext context) => PerformableActionsBuilder(
    actions: actions,
    builder: (builderContext, controller) => IconButton(
      focusNode: focusNode,
      onPressed: controller.toggle,
      icon: const Icon(Icons.more_vert),
      tooltip: tooltip,
    ),
  );
}
