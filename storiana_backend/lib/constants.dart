import 'package:uuid/uuid.dart';

/// The UUID generator to use.
const _uuidGenerator = Uuid();

/// Generate a new ID.
String newId() => _uuidGenerator.v7();

/// The key where player options will be stored.
const playerOptionsPreferencesKey =
    'interactive_fiction_builder_player_preferences';
