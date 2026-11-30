import 'package:flutter_soloud/flutter_soloud.dart';
import 'package:storiana_backend/storiana_backend.dart';

/// Hold a reference to a [SoundReference] [id], and its sound [handle].
class PlayingSoundReference {
  /// Create an instance.
  const PlayingSoundReference({required this.id, required this.handle});

  /// The ID of the [SoundReference] which is being played.
  final int id;

  /// The sound handle.
  final SoundHandle handle;
}
