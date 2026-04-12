import 'dart:async';
import 'dart:typed_data';
import 'package:record/record.dart';
import 'package:permission_handler/permission_handler.dart';

class AudioService {
  final AudioRecorder _recorder = AudioRecorder();
  StreamSubscription<Uint8List>? _subscription;

  Future<bool> checkPermission() async {
    final status = await Permission.microphone.request();
    return status.isGranted;
  }

  Future<Stream<Uint8List>?> startStream() async {
    if (await _recorder.hasPermission()) {
      final stream = await _recorder.startStream(
        const RecordConfig(
          encoder: AudioEncoder.pcm16bits,
          sampleRate: 44100,
          numChannels: 1,
        ),
      );
      return stream;
    }
    return null;
  }

  Future<void> stop() async {
    await _recorder.stop();
    await _subscription?.cancel();
  }

  void dispose() {
    _recorder.dispose();
  }
}
