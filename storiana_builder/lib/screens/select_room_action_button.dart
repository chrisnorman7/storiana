import 'package:backstreets_widgets/extensions.dart';
import 'package:backstreets_widgets/screens.dart';
import 'package:backstreets_widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storiana_backend/storiana_backend.dart';

/// A screen for selecting a [RoomActionButton].
class SelectRoomActionButton extends StatelessWidget {
  /// Create an instance.
  const SelectRoomActionButton({
    required this.onChanged,
    this.title = 'Select Button',
    super.key,
  });

  /// The function to call when a new [RoomActionButton] is selected.
  final ValueChanged<RoomActionButton> onChanged;

  /// The title of the [Scaffold].
  final String title;

  /// Build the widget.
  @override
  Widget build(BuildContext context) {
    const buttons = RoomActionButton.values;
    return Cancel(
      child: SimpleScaffold(
        title: title,
        body: ListView.builder(
          itemBuilder: (context, index) {
            final button = buttons[index];
            return ListTile(
              autofocus: index == 0,
              title: Text(button.name),
              onTap: () {
                context.pop();
                onChanged(button);
              },
            );
          },
          itemCount: buttons.length,
          shrinkWrap: true,
        ),
      ),
    );
  }
}
