import 'package:backstreets_widgets/screens.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_soloud/flutter_soloud.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storiana_backend/storiana_backend.dart';

/// A top-level widget for playing a game.
class GameApp extends ConsumerStatefulWidget {
  /// Create an instance.
  const GameApp({super.key, required this.gameInformation});

  /// The game information to use.
  final GameInformation gameInformation;

  /// Create state for this widget.
  @override
  GameAppState createState() => GameAppState();
}

/// State for [GameApp].
class GameAppState extends ConsumerState<GameApp> {
  /// Whether audio is running.
  late bool _audioRunning;

  /// The database to use.
  late final GameDatabase database;

  /// Initialise state.
  @override
  void initState() {
    super.initState();
    _audioRunning = !kIsWeb;
    database = loadDatabase(widget.gameInformation);
    RendererBinding.instance.ensureSemantics();
  }

  /// Dispose of the widget.
  @override
  void dispose() {
    super.dispose();
    database.close();
  }

  /// Build a widget.
  @override
  Widget build(BuildContext context) {
    final audioRunning = _audioRunning;
    if (!audioRunning) {
      return SimpleScaffold(
        title: 'Start Game',
        body: Center(
          child: TextButton(
            onPressed: () async {
              await SoLoud.instance.init();
              if (mounted) {
                setState(() {
                  _audioRunning = true;
                });
              }
            },
            autofocus: true,
            child: const Text('Start Game'),
          ),
        ),
      );
    }
    final value = ref.watch(playerOptionsProvider);
    return AsyncValueBuilder(
      value: value,
      builder: (options) =>
          PlayGame(database: database, playerOptions: options),
      error: ErrorScreen.withPositional,
      loading: LoadingScreen.new,
    );
  }
}
