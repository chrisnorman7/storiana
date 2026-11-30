import 'package:flutter_audio_games/flutter_audio_games.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storiana_backend/src/game_information.dart';
import 'package:storiana_backend/src/screens/game_app.dart';

/// A simple function to run a game in one statement.
void runGame({
  required String name,

  required String organisation,

  required String assetKey,
  Color primaryThemeColour = Colors.deepPurple,
}) {
  final gameInformation = GameInformation(
    name: name,
    organisation: organisation,
    assetKey: assetKey,
  );
  runApp(
    ProviderScope(
      child: MaterialApp(
        home: SoLoudScope(child: GameApp(gameInformation: gameInformation)),
        theme: ThemeData.from(
          colorScheme: ColorScheme.fromSeed(seedColor: primaryThemeColour),
        ),
      ),
    ),
  );
}
