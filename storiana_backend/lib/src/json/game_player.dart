import 'package:json_annotation/json_annotation.dart';

part 'game_player.g.dart';

/// A player in a game.
@JsonSerializable()
class GamePlayer {
  /// Create an instance.
  GamePlayer({
    required this.id,
    required this.startingPointId,
    required this.roomId,
    required this.worldFlagValues,
  });

  /// Create an instance from a JSON object.
  factory GamePlayer.fromJson(Map<String, dynamic> json) =>
      _$GamePlayerFromJson(json);

  /// The ID of this player.
  final String id;

  /// The ID of the starting point that this player started with.
  final int startingPointId;

  /// The ID of the room the player is currently in.
  int roomId;

  /// The values of world flags for this player.
  final Map<int, int> worldFlagValues;

  /// Convert an instance to JSON.
  Map<String, dynamic> toJson() => _$GamePlayerToJson(this);
}
