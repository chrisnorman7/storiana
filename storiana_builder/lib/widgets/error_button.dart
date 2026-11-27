import 'package:backstreets_widgets/extensions.dart';
import 'package:material_ui/material_ui.dart';

/// A [TextButton] which shows an error.
class ErrorButton extends StatelessWidget {
  /// Create an instance.
  const ErrorButton({
    required this.error,
    required this.stackTrace,
    this.focusNode,
    this.autofocus = false,
    super.key,
  });

  /// The error to show.
  final Object error;

  /// The stack trace to show.
  final StackTrace stackTrace;

  /// The focus node to use.
  final FocusNode? focusNode;

  /// Whether the [TextButton] should be autofocused.
  final bool autofocus;

  /// Build the widget.
  @override
  Widget build(BuildContext context) {
    final string = '$error\n$stackTrace';
    return TextButton(
      autofocus: autofocus,
      onPressed: string.copyToClipboard,
      focusNode: focusNode,
      child: Text(string),
    );
  }
}
