import 'package:backstreets_widgets/extensions.dart';
import 'package:backstreets_widgets/screens.dart';
import 'package:material_ui/material_ui.dart';

/// A [TextButton] which is used to edit [text].
class EditTextButton extends StatelessWidget {
  /// Create an instance.
  const EditTextButton({
    required this.text,
    required this.onDone,
    this.labelText = 'Text',
    this.title = 'Set Text',
    this.validator,
    this.autofocus = false,
    this.focusNode,
    super.key,
  });

  /// The text to use.
  final String text;

  /// The function to call when [[text] changes.
  final ValueChanged<String> onDone;

  /// The label for the [TextFormField].
  final String labelText;

  /// The title for the resulting [GetText].
  final String title;

  /// The validator to use.
  final String? Function(String? value)? validator;

  /// Whether the button should be autofocused.
  final bool autofocus;

  /// The focus node to use.
  final FocusNode? focusNode;

  /// Build the widget.
  @override
  Widget build(BuildContext context) => TextButton(
    focusNode: focusNode,
    onPressed: () => context.pushWidgetBuilder(
      (innerContext) => GetText(
        onDone: (value) {
          innerContext.pop();
          onDone(value);
        },
        labelText: labelText,
        text: text,
        title: title,
        validator: validator,
      ),
    ),
    autofocus: autofocus,
    child: Text(text),
  );
}
