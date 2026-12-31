import 'dart:io';

import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';
import 'package:uuid/uuid.dart';

enum LocalImageSource { camera, gallery }

class LocalMediaAsset {
  const LocalMediaAsset({
    required this.type,
    required this.relativePath,
    this.durationSec,
  });

  final String type;
  final String relativePath;
  final int? durationSec;
}

class LocalMediaService {
  LocalMediaService({
    required this.documentsDirectory,
    ImagePicker? imagePicker,
    AudioRecorder? recorder,
  }) : _imagePicker = imagePicker ?? ImagePicker(),
       _recorder = recorder ?? AudioRecorder();

  static const _uuid = Uuid();

  final Directory documentsDirectory;
  final ImagePicker _imagePicker;
  final AudioRecorder _recorder;
  String? _recordingPath;
  DateTime? _recordingStartedAt;

  static Future<LocalMediaService> forApp() async => LocalMediaService(
    documentsDirectory: await getApplicationDocumentsDirectory(),
  );

  Future<LocalMediaAsset?> pickImage({
    required LocalImageSource source,
    required String type,
  }) async {
    if (type != 'design_photo' && type != 'register_photo') {
      throw ArgumentError.value(type, 'type', 'Use an image attachment type.');
    }
    final image = await _imagePicker.pickImage(
      source: source == LocalImageSource.camera
          ? ImageSource.camera
          : ImageSource.gallery,
    );
    if (image == null) return null;

    final relativePath = p.posix.join('media', '${_uuid.v4()}.jpg');
    final target = File(resolvePath(relativePath));
    await target.parent.create(recursive: true);
    final compressed = await FlutterImageCompress.compressAndGetFile(
      image.path,
      target.path,
      minWidth: 1080,
      minHeight: 1080,
      quality: 70,
      format: CompressFormat.jpeg,
    );
    if (compressed == null || !await target.exists()) {
      throw StateError('Could not compress the selected image.');
    }
    return LocalMediaAsset(type: type, relativePath: relativePath);
  }

  Future<void> startVoiceNote() async {
    if (_recordingPath != null) {
      throw StateError('A voice note is already being recorded.');
    }
    if (!await _recorder.hasPermission()) {
      throw StateError('Microphone permission was denied.');
    }
    final relativePath = p.posix.join('media', '${_uuid.v4()}.m4a');
    final file = File(resolvePath(relativePath));
    await file.parent.create(recursive: true);
    await _recorder.start(
      const RecordConfig(encoder: AudioEncoder.aacLc),
      path: file.path,
    );
    _recordingPath = relativePath;
    _recordingStartedAt = DateTime.now();
  }

  Future<LocalMediaAsset> stopVoiceNote() async {
    final relativePath = _recordingPath;
    final startedAt = _recordingStartedAt;
    if (relativePath == null || startedAt == null) {
      throw StateError('There is no voice note recording to stop.');
    }
    final stoppedPath = await _recorder.stop();
    _recordingPath = null;
    _recordingStartedAt = null;
    if (stoppedPath == null || !await File(stoppedPath).exists()) {
      throw StateError('The voice note could not be saved.');
    }
    final duration = DateTime.now().difference(startedAt).inSeconds;
    return LocalMediaAsset(
      type: 'voice_note',
      relativePath: relativePath,
      durationSec: duration,
    );
  }

  String resolvePath(String relativePath) {
    final segments = relativePath.split('/');
    if (relativePath.contains('\\') ||
        p.isAbsolute(relativePath) ||
        segments.any(
          (segment) => segment.isEmpty || segment == '.' || segment == '..',
        )) {
      throw ArgumentError.value(relativePath, 'relativePath');
    }
    final resolved = p.normalize(
      p.joinAll([documentsDirectory.path, ...segments]),
    );
    if (!p.isWithin(documentsDirectory.path, resolved)) {
      throw ArgumentError.value(relativePath, 'relativePath');
    }
    return resolved;
  }

  Future<void> deleteAsset(String relativePath) async {
    final file = File(resolvePath(relativePath));
    if (await file.exists()) await file.delete();
  }

  Future<void> dispose() async {
    if (await _recorder.isRecording()) {
      await _recorder.cancel();
    }
    final unfinishedPath = _recordingPath;
    _recordingPath = null;
    _recordingStartedAt = null;
    if (unfinishedPath != null) await deleteAsset(unfinishedPath);
    await _recorder.dispose();
  }
}
