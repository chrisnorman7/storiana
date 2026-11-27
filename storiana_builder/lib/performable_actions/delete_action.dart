import 'dart:async';

import 'package:backstreets_widgets/shortcuts.dart';
import 'package:backstreets_widgets/widgets.dart';

/// A [PerformableAction] which deletes something.
class DeleteAction extends PerformableAction {
  /// Create an instance.
  DeleteAction(FutureOr<void> Function() onDelete)
    : super(name: 'Delete', activator: deleteShortcut, invoke: onDelete);
}
