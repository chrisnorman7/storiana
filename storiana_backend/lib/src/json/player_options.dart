import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:storiana_backend/_constants.dart';
import 'package:storiana_backend/_database.dart';
import 'package:storiana_backend/src/json/game_player.dart';

part 'player_options.g.dart';

/// The player-facing options.
@JsonSerializable()
class PlayerOptions {
  /// Create an instance.
  const PlayerOptions({required this.players});

  /// Create an instance from a JSON object.
  factory PlayerOptions.fromJson(Map<String, dynamic> json) =>
      _$PlayerOptionsFromJson(json);

  /// The map of UUID's to game players.
  final Map<String, List<GamePlayer>> players;

  /// Convert an instance to JSON.
  Map<String, dynamic> toJson() => _$PlayerOptionsToJson(this);

  /// Save the options.
  Future<void> save() async {
    final preferences = SharedPreferencesAsync();
    await preferences.setString(playerOptionsPreferencesKey, jsonEncode(this));
  }

  /// Save [player].
  Future<void> savePlayer(GameDatabase database, GamePlayer player) async {
    final configuration = await database.managers.gameConfigurations
        .getSingle();
    final existingPlayers = (players[configuration.uuid] ?? <GamePlayer>[])
      ..removeWhere(
        (p) => p.id == player.id || p.startingPointId == player.startingPointId,
      )
      ..add(player);
    players[configuration.uuid] = existingPlayers;
    await save();
  }
}
