import 'dart:io';

import 'package:backstreets_widgets/extensions.dart';
import 'package:drift/native.dart';
import 'package:filesize/filesize.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as path;
import 'package:storiana_backend/storiana_backend.dart';
import 'package:storiana_builder/screens/edit_game.dart';

/// A [ListTile] which shows a game [file].
class GameFileListTile extends ConsumerWidget {
  /// Create an instance.
  const GameFileListTile({
    required this.file,
    this.autofocus = false,
    super.key,
  });

  /// The file to use.
  final File file;

  /// Whether the [ListTile] should be autofocused.
  final bool autofocus;

  /// Build the widget.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final title = Text(path.basenameWithoutExtension(file.path));
    final size = Text(filesize(file.statSync().size));
    return ListTile(
      autofocus: autofocus,
      title: title,
      subtitle: size,
      onTap: () => context.pushWidgetBuilder(
        (_) => EditGame(database: GameDatabase(NativeDatabase(file))),
      ),
    );
  }
}
