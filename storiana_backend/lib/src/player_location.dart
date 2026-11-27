import 'package:storiana_backend/_database.dart';

/// The location of a player.
class PlayerLocation {
  /// Create an instance.
  const PlayerLocation({required this.zone, required this.room});

  /// The zone where [room] is located.
  final Zone zone;

  /// The room where the player is located.
  final Room room;
}
