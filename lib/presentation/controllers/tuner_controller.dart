import 'dart:typed_data';
import 'package:get/get.dart';
import 'package:pitch_detector_dart/pitch_detector.dart';
import 'package:tuner_app/data/services/audio_service.dart';
import 'package:tuner_app/domain/entities/tuning_data.dart';
import 'package:tuner_app/core/utils/note_helper.dart';

class TunerController extends GetxController {
  final AudioService _audio = AudioService();
  late PitchDetector _pitchDetector;
  
  final Rx<Tuning> tuning = Tuning.empty().obs;
  final RxBool isListening = false.obs;
  
  final List<int> _buffer = [];
  static const int _requiredSamples = 2048;
  static const int _requiredBytes = _requiredSamples * 2; 

  int _packetCount = 0;
  int _totalBytesReceived = 0;

  @override
  void onInit() {
    super.onInit();
    final sr = _audio.sampleRate.toDouble();
    print("🚀 [TunerController.onInit] Inicializando PitchDetector com sampleRate=$sr, bufferSize=$_requiredSamples");
    _pitchDetector = PitchDetector(audioSampleRate: sr, bufferSize: _requiredSamples);
    print("✅ [TunerController.onInit] PitchDetector criado com sucesso.");
  }

  Future<void> toggle() async {
    print("👆 [TunerController.toggle] Botão pressionado! isListening=${isListening.value}");
    if (isListening.value) {
      await stop();
    } else {
      await start();
    }
  }

  DateTime _lastLogTime = DateTime.now();

  Future<void> start() async {
    print("▶️ [TunerController.start] === INICIANDO AFINADOR ===");
    _packetCount = 0;
    _totalBytesReceived = 0;

    final hasPermission = await _audio.authorize();
    if (!hasPermission) {
      print("❌ Permissão de microfone NEGADA!");
      Get.snackbar('Erro', 'Permissão de microfone negada');
      return;
    }

    final stream = await _audio.start();
    if (stream != null) {
      isListening.value = true;
      _buffer.clear(); 
      stream.listen(
        (Uint8List data) {
          _packetCount++;
          _totalBytesReceived += data.length;
          if (_packetCount <= 3 || _packetCount % 100 == 0) {
            print("📦 Pacote #$_packetCount: ${data.length} bytes (total: $_totalBytesReceived)");
          }
          _processAudio(data);
        },
        onError: (error, stack) {
          print("❌ [Stream] ERRO: $error");
        },
        onDone: () {
          print("🏁 [Stream] Finalizado. Pacotes: $_packetCount, Bytes: $_totalBytesReceived");
        },
        cancelOnError: false,
      );
      print("✅ Listener registrado. Aguardando dados...");
    } else {
      print("⚠️ Stream retornou NULO!");
    }
  }

  Future<void> stop() async {
    print("⏹️ Parando. Pacotes: $_packetCount, Bytes: $_totalBytesReceived");
    await _audio.stop();
    isListening.value = false;
    tuning.value = Tuning.empty();
  }

  void _processAudio(Uint8List data) async {
    _buffer.addAll(data);
    
    final now = DateTime.now();
    final shouldLog = now.difference(_lastLogTime).inMilliseconds >= 1000;

    while (_buffer.length >= _requiredBytes) {
      final frameBytes = Uint8List.fromList(_buffer.sublist(0, _requiredBytes));
      // Janela deslizante de 50%
      _buffer.removeRange(0, _requiredBytes ~/ 2);

      // Converter PCM16 bytes para Float64 normalizado [-1.0, 1.0]
      // e aplicar redução de ganho para evitar saturação
      final List<double> floatSamples = List<double>.filled(_requiredSamples, 0.0);
      double maxAmpValue = 0.0;
      for (int i = 0; i < _requiredSamples; i++) {
        final byteIndex = i * 2;
        int sample = (frameBytes[byteIndex + 1] << 8) | frameBytes[byteIndex];
        if (sample > 32767) sample -= 65536; // two's complement
        final normalized = sample / 32768.0;
        // Aplicar ganho de 0.3 para compensar a saturação do mic
        floatSamples[i] = normalized * 0.3;
        if (normalized.abs() > maxAmpValue) maxAmpValue = normalized.abs();
      }

      // Usar getPitchFromFloatBuffer para ter controle total sobre o sinal
      final result = await _pitchDetector.getPitchFromFloatBuffer(floatSamples);
      
      if (shouldLog) {
        final ampPercent = (maxAmpValue * 100).toStringAsFixed(0);
        if (result.pitched) {
          print("🎯 [YIN] Freq: ${result.pitch.toStringAsFixed(1)} Hz | Prob: ${(result.probability * 100).toStringAsFixed(0)}% | Amp: $ampPercent%");
        } else {
          print("🔇 [YIN] Sem nota | pitched=${result.pitched} | prob=${result.probability.toStringAsFixed(2)} | Amp: $ampPercent%");
        }
        _lastLogTime = now;
      }
      
      if (result.pitched && result.probability > 0.6) { 
        tuning.value = NoteHelper.process(result.pitch);
        if (shouldLog) {
          print("🎵 Nota: ${tuning.value.note} | ${tuning.value.frequency.toStringAsFixed(1)} Hz | Cents: ${tuning.value.cents.toStringAsFixed(1)} | Afinado: ${tuning.value.inTune}");
        }
      }
    }
  }

  @override
  void onClose() {
    _audio.dispose();
    super.onClose();
  }
}
