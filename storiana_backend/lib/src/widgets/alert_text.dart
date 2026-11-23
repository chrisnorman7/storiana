import 'package:material_ui/material_ui.dart';

/// Show some [text] as an alert inside a [Text] widget.
class AlertText extends StatelessWidget {
  /// Create an instance.
  const AlertText({required this.text, super.key});

  /// The text to show.
  final String text;

  /// Build the widget.
  @override
  Widget build(BuildContext context) => Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Focus(
        autofocus: true,
        child: Text(
          text,
          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
      ),
    ],
  );
}
