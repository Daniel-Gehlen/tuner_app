import 'dart:async';
import 'dart:typed_data';
import 'package:record/record.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class AudioService {
  final AudioRecorder _recorder = AudioRecorder();
  StreamSubscription<Uint8List>? _subscription;

  // Browsers typically use 48000 Hz; native platforms use 44100 Hz
  int get sampleRate => kIsWeb ? 48000 : 44100;

  Future<bool> authorize() async {
    print("🔐 [AudioService.authorize] Verificando permissão do microfone...");
    try {
      final hasPermission = await _recorder.hasPermission();
      print("🔐 [AudioService.authorize] Resultado: hasPermission=$hasPermission");
      return hasPermission;
    } catch (e, stack) {
      print("❌ [AudioService.authorize] EXCEÇÃO: $e");
      print("   Stack: $stack");
      return false;
    }
  }

  Future<Stream<Uint8List>?> start() async {
    print("🎙️ [AudioService.start] Iniciando captura. sampleRate=$sampleRate (kIsWeb=$kIsWeb)");
    try {
      final hasPerm = await _recorder.hasPermission();
      if (hasPerm) {
        final stream = await _recorder.startStream(
          RecordConfig(
            encoder: AudioEncoder.pcm16bits,
            sampleRate: sampleRate,
            numChannels: 1,
          ),
        );
        print("✅ [AudioService.start] Stream criado! isRecording=${await _recorder.isRecording()}");
        return stream;
      }
      print("⚠️ [AudioService.start] Sem permissão.");
      return null;
    } catch (e, stack) {
      print("❌ [AudioService.start] EXCEÇÃO: $e");
      print("   Stack: $stack");
      return null;
    }
  }

  Future<void> stop() async {
    print("⏹️ [AudioService.stop] Parando gravação...");
    try {
      await _recorder.stop();
      await _subscription?.cancel();
      print("✅ [AudioService.stop] Parado.");
    } catch (e, stack) {
      print("❌ [AudioService.stop] EXCEÇÃO: $e");
      print("   Stack: $stack");
    }
  }

  void dispose() {
    _recorder.dispose();
  }
}
