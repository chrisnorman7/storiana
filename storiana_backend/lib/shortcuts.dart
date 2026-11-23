import 'package:backstreets_widgets/shortcuts.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// The shortcut for recording sounds.
final recordShortcut = CrossPlatformSingleActivator(
  LogicalKeyboardKey.keyR,
  shift: true,
);

/// The shortcut to trigger button a.
const buttonAShortcut = SingleActivator(LogicalKeyboardKey.arrowUp);

/// The shortcut to trigger button b.
const buttonBShortcut = SingleActivator(LogicalKeyboardKey.arrowRight);

/// The shortcut to trigger button c.
const buttonCShortcut = SingleActivator(LogicalKeyboardKey.arrowDown);

/// The shortcut to trigger button d.
const buttonDShortcut = SingleActivator(LogicalKeyboardKey.arrowLeft);

/// The shortcut  to use for replacing sound files.
final replaceSoundFileShortcut = CrossPlatformSingleActivator(
  LogicalKeyboardKey.keyF,
  shift: true,
);

/// The shortcut for moving something.
final moveShortcut = CrossPlatformSingleActivator(LogicalKeyboardKey.period);

/// The shortcut for opening a new recording screen.
final newRecordingShortcut = CrossPlatformSingleActivator(
  LogicalKeyboardKey.keyN,
  shift: true,
);

/// The shortcuts to load up the conditions editor.
final conditionsShortcut = CrossPlatformSingleActivator(
  LogicalKeyboardKey.keyC,
  shift: true,
);

/// The shortcut to load up the effects screen.
final effectsShortcut = CrossPlatformSingleActivator(
  LogicalKeyboardKey.keyE,
  shift: true,
);

/// The shortcut to show the actions editor.
final editActionsShortcut = CrossPlatformSingleActivator(
  LogicalKeyboardKey.keyA,
  shift: true,
);

/// The edit shortcut.
final editShortcut = CrossPlatformSingleActivator(
  LogicalKeyboardKey.keyE,
  shift: true,
);
