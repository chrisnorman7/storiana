import 'package:backstreets_widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storiana_builder/shortcuts.dart';

/// An action for editing something.
class EditAction extends PerformableAction {
  /// Create an instance.
  EditAction({required VoidCallback invoke})
    : super(name: 'Edit', activator: editShortcut, invoke: invoke);
}
