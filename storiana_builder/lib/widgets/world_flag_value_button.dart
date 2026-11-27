import 'package:backstreets_widgets/extensions.dart';
import 'package:backstreets_widgets/widgets.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storiana_backend/storiana_backend.dart';
import 'package:storiana_builder/widgets/edit_text_button.dart';

/// A [TextButton] which allows the changing of a [worldFlag] [value].
class WorldFlagValueButton extends StatelessWidget {
  /// Create an instance.
  const WorldFlagValueButton({
    required this.worldFlag,
    required this.value,
    required this.onChanged,
    this.focusNode,
    super.key,
  });

  /// The world flag to use.
  final WorldFlag worldFlag;

  /// The value of the [worldFlag].
  ///
  /// The [value] is most likely the [worldFlag]'#s default value, but could be
  /// a value from a [RoomActionEffect] instance.
  final int value;

  /// The function to call when the [value] changes.
  final ValueChanged<int> onChanged;

  /// The focus node to use.
  final FocusNode? focusNode;

  /// Build the widget.
  @override
  Widget build(BuildContext context) {
    final stateNames = worldFlag.stateNames;
    if (stateNames.isEmpty) {
      return EditTextButton(
        focusNode: focusNode,
        text: value.toString(),
        onDone: (value) {
          onChanged(int.parse(value));
        },
        labelText: 'Value',
        title: 'Set Value',
        validator: FormBuilderValidators.compose([
          FormBuilderValidators.required(),
          FormBuilderValidators.integer(),
        ]),
      );
    }
    return PerformableActionsBuilder(
      actions: [
        for (var i = 0; i < stateNames.length; i++)
          PerformableAction(
            name: stateNames[i],
            checked: value == i,
            invoke: () {
              onChanged(i);
            },
          ),
      ],
      builder: (builderContext, controller) => TextButton(
        focusNode: focusNode,
        onPressed: controller.toggle,
        child: Text(stateNames[value]),
      ),
    );
  }
}
