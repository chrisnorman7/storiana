import 'package:file_selector/file_selector.dart';

/// The file extension to use for editable game files.
const modifiableGameFileExtension = '.sqlite3';

/// The file extension to use for unmodifiable game files.
const unmodifiableGameFileExtension = '.game';

/// The file extensions for audio files.
const audioFileExtensions = ['.mp3', '.wav', '.ogg'];

/// The sound file extensions group.
final audioFileExtensionsGroup = XTypeGroup(
  label: 'Audio Files',
  extensions: audioFileExtensions.map((x) => x.substring(1)).toList(),
  uniformTypeIdentifiers: const ['music.mp3', 'door.wav'],
);

/// The default sound volume for previewing sounds.
const defaultSoundVolume = 0.2;

/// The minimum volume.
const minVolume = 0.0;

/// The maximum volume.
const maxVolume = 10.0;
