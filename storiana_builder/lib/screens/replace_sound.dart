import 'package:backstreets_widgets/extensions.dart';
import 'package:backstreets_widgets/screens.dart';
import 'package:backstreets_widgets/widgets.dart';
import 'package:drift/drift.dart';
import 'package:file_selector/file_selector.dart';
import 'package:flutter_audio_games/flutter_audio_games.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_soloud/flutter_soloud.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storiana_backend/database.dart';
import 'package:storiana_backend/providers.dart';
import 'package:storiana_backend/storiana_backend.dart';
import 'package:storiana_backend/widgets.dart';

/// A screen for replacing a [soundData] with a new [file].
class ReplaceSound extends ConsumerStatefulWidget {
  /// Create an instance.
  const ReplaceSound({
    required this.database,
    required this.soundData,
    required this.file,
    super.key,
  });

  /// The database to use.
  final GameDatabase database;

  /// The sound to replace.
  final SoundData soundData;

  /// The file to replace the contents of [soundData] with.
  final XFile file;

  /// Create state for this widget.
  @override
  ReplaceSoundState createState() => ReplaceSoundState();
}

/// State for [ReplaceSound].
class ReplaceSoundState extends ConsumerState<ReplaceSound> {
  /// Any error to show.
  String? _error;

  /// Initialise state.
  @override
  void initState() {
    super.initState();
    _replaceSound();
  }

  /// Build a widget.
  @override
  Widget build(BuildContext context) {
    final error = _error;
    if (error != null) {
      return Cancel(
        child: SimpleScaffold(
          title: 'Error',
          body: AlertText(text: error),
        ),
      );
    }
    return const LoadingScreen();
  }

  /// Perform the replacement.
  Future<void> _replaceSound() async {
    if (!SoLoud.instance.isInitialized) {
      await SoLoud.instance.init();
    }
    final filePath = widget.file.path;
    final bytes = await widget.file.readAsBytes();
    if (mounted) {
      await context.sourceLoader.disposeSound(
        SoundFromDatabase(
          database: widget.database,
          id: widget.soundData.id,
          destroy: true,
        ),
      );
    }
    try {
      final source = await SoLoud.instance.loadMem(filePath, bytes);
      await SoLoud.instance.disposeSource(source);
      await widget.database.managers.soundDatas
          .filter((f) => f.id.equals(widget.soundData.id))
          .update((o) => o(data: Value(bytes)));
      final soundCollection = await ref.read(
        soundCollectionProvider((
          database: widget.database,
          id: widget.soundData.collectionId,
        )).future,
      );
      ref.invalidate(
        soundsProvider((
          database: widget.database,
          soundCollection: soundCollection,
        )),
      );
      // ignore: avoid_catches_without_on_clauses
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = 'Error loading file ${widget.file.path}: $e';
        });
      }
      return;
    }
    if (mounted) {
      context.pop();
    }
  }
}
