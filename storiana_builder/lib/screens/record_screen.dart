import 'dart:io';

import 'package:backstreets_widgets/extensions.dart';
import 'package:backstreets_widgets/screens.dart';
import 'package:backstreets_widgets/widgets.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';
import 'package:storiana_backend/database.dart';
import 'package:storiana_backend/providers.dart';
import 'package:storiana_backend/widgets.dart';
import 'package:storiana_builder/providers.dart';

/// A class which describes how a [SoundData] should be created.
class CreateSoundData {
  /// Create an instance.
  const CreateSoundData({
    required this.soundCollection,
    required this.name,
    this.onCreate,
  });

  /// The sound collection to use when creating the new [SoundData].
  final SoundCollection soundCollection;

  /// The name to use for the new recording.
  ///
  /// This will become the name of the [SoundData] row.
  final String name;

  /// The function to call when the new [SoundData] is created.
  final ValueChanged<SoundData>? onCreate;
}

/// A screen for recording audio to the [database].
class RecordScreen extends ConsumerStatefulWidget {
  /// Create an instance.
  const RecordScreen({
    required this.database,
    this.onSoundRecorded,
    this.createSoundData,
    this.title = 'Record Audio',
    this.defaultInputDeviceLabel = '<Default Device>',
    super.key,
  });

  /// The database to use.
  final GameDatabase database;

  /// A function to call when audio has been recorded.
  final ValueChanged<Uint8List>? onSoundRecorded;

  /// Settings for a newly-created [SoundData].
  ///
  /// If [createSoundData] is `null`, no [SoundData] will be created.
  final CreateSoundData? createSoundData;

  /// The title of the screen.
  final String title;

  /// The label for the default input device.
  final String defaultInputDeviceLabel;

  /// Create state for this widget.
  @override
  RecordScreenState createState() => RecordScreenState();
}

/// State for [RecordScreen].
class RecordScreenState extends ConsumerState<RecordScreen> {
  /// The recorder to use.
  late final AudioRecorder _recorder;

  /// The state of permissions.
  ///
  /// If [_hasPermission] == `null`, then permissions have not yet been checked.
  bool? _hasPermission;

  /// Whether recording is in progress.
  late bool _recording;

  /// Whether to automatically adjust gain.
  late bool _autoGain;

  /// Whether echo cancelation should be enabled.
  late bool _echoCancel;

  /// Whether noise suppression should be enabled.
  late bool _noiseSuppress;

  /// The input channel to use.
  ///
  /// If [_inputDevice] is `null`, the default device will be used.
  late InputDevice? _inputDevice;

  /// The number of channels to use.
  ///
  /// If [_channels] is `2`, then recording will happen in stereo.
  ///
  /// If [_channels] is `1`, then the recording will be mono.
  late int _channels;

  /// Initialise state.
  @override
  void initState() {
    super.initState();
    _recorder = AudioRecorder();
    _recording = false;
    _autoGain = false;
    _echoCancel = false;
    _noiseSuppress = false;
    _channels = 2;
    _inputDevice = null;
  }

  /// Dispose of the widget.
  @override
  void dispose() {
    _recorder.dispose();
    super.dispose();
  }

  /// Build a widget.
  @override
  Widget build(BuildContext context) {
    final hasPermission = _hasPermission;
    if (hasPermission == null) {
      _checkPermission();
      return SimpleScaffold(
        title: widget.title,
        body: const AlertText(text: 'Checking permissions.'),
      );
    } else if (!hasPermission) {
      return Cancel(
        child: SimpleScaffold(
          title: widget.title,
          body: const AlertText(text: 'You must grant recording permissions.'),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () => setState(() => _hasPermission = null),
            label: const Text(
              'Request Permissions',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      );
    }
    if (_recording) {
      return SimpleScaffold(
        title: widget.title,
        body: Center(
          child: IconButton(
            autofocus: true,
            onPressed: _stopRecording,
            icon: const Icon(Icons.stop),
            tooltip: 'Stop recording',
          ),
        ),
      );
    }
    final value = ref.watch(inputDevicesProvider(_recorder));
    return Cancel(
      child: SimpleScaffold(
        title: 'Recording Settings',
        body: AsyncValueBuilder(
          value: value,
          builder: (devices) => ListView(
            shrinkWrap: true,
            children: [
              ListTile(
                title: const Text('Channels'),
                subtitle: Text(_channels == 1 ? 'Mono' : 'Stereo'),
                onTap: () {
                  final n = _channels == 1 ? 2 : 1;
                  setState(() => _channels = n);
                },
              ),
              PerformableActionsBuilder(
                actions: [
                  for (final device in [null, ...devices])
                    PerformableAction(
                      name: device?.label ?? widget.defaultInputDeviceLabel,
                      checked: _inputDevice == device,
                      invoke: () => setState(() => _inputDevice = device),
                    ),
                ],
                builder: (builderContext, controller) => ListTile(
                  title: const Text('Input Device'),
                  subtitle: Text(
                    _inputDevice?.label ?? widget.defaultInputDeviceLabel,
                  ),
                  onTap: controller.toggle,
                ),
              ),
              CheckboxListTile(
                value: _autoGain,
                onChanged: (value) =>
                    setState(() => _autoGain = value ?? false),
                title: const Text('Auto Gain'),
              ),
              CheckboxListTile(
                value: _echoCancel,
                onChanged: (value) =>
                    setState(() => _echoCancel = value ?? false),
                title: const Text('Echo Cancellation'),
              ),
              CheckboxListTile(
                value: _noiseSuppress,
                onChanged: (value) =>
                    setState(() => _noiseSuppress = value ?? false),
                title: const Text('Noise Suppression'),
              ),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          autofocus: true,
          onPressed: _startRecording,
          tooltip: 'Start recording',
          child: const Icon(Icons.record_voice_over),
        ),
      ),
    );
  }

  Future<void> _checkPermission() async {
    final hasPermission = await _recorder.hasPermission();
    if (mounted) {
      setState(() {
        _hasPermission = hasPermission;
      });
    }
  }

  /// Start recording.
  Future<void> _startRecording() async {
    final directory = await getTemporaryDirectory();
    final file = File(
      path.join(
        directory.path,
        'recording_${DateTime.now().microsecondsSinceEpoch}.wav',
      ),
    );
    await _recorder.start(
      RecordConfig(
        encoder: AudioEncoder.wav,
        autoGain: _autoGain,
        device: _inputDevice,
        echoCancel: _echoCancel,
        noiseSuppress: _noiseSuppress,
        numChannels: _channels,
      ),
      path: file.path,
    );
    if (mounted) {
      setState(() {
        _recording = true;
      });
    }
  }

  /// Stop recording.
  Future<void> _stopRecording() async {
    final path = await _recorder.stop();
    if (path == null) {
      if (mounted) {
        setState(() {
          _recording = false;
        });
      }
      return;
    }
    final file = File(path);
    final buffer = file.readAsBytesSync();
    file.deleteSync(recursive: true);
    if (mounted) {
      context.pop();
    }
    final uint8list = Uint8List.fromList(buffer);
    widget.onSoundRecorded?.call(uint8list);
    final createSoundData = widget.createSoundData;
    if (createSoundData != null) {
      final soundData = await widget.database.managers.soundDatas
          .createReturning(
            (o) => o(
              collectionId: createSoundData.soundCollection.id,
              data: uint8list,
              name: createSoundData.name,
            ),
          );
      createSoundData.onCreate?.call(soundData);
      ref.invalidate(
        soundsProvider((
          database: widget.database,
          soundCollection: createSoundData.soundCollection,
        )),
      );
    }
  }
}
