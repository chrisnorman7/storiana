/// Holds information about a game.
class GameInformation {
  /// The name of the game.
  final String name;

  /// The name of the organisation that makes this game.
  final String organisation;

  /// The asset key to load the database from.
  final String assetKey;

  /// Create an instance.
  const GameInformation({
    required this.name,
    required this.organisation,
    required this.assetKey,
  });
}
