import 'dart:typed_data';
import 'package:get/get.dart';
import 'package:pitch_detector_dart/pitch_detector.dart';
import 'package:tuner_app/data/services/audio_service.dart';
import 'package:tuner_app/domain/entities/tuning_data.dart';
import 'package:tuner_app/core/utils/note_helper.dart';

class TunerController extends GetxController {
  final AudioService _audioService = AudioService();
  late PitchDetector _pitchDetector;
  
  final Rx<TuningData> currentTuning = TuningData.empty().obs;
  final RxBool isListening = false.obs;
  
  // Audio buffer to accumulate samples
  final List<int> _audioBuffer = [];
  static const int _requiredSamples = 2048;
  static const int _requiredBytes = _requiredSamples * 2; // PCM16 uses 2 bytes per sample

  @override
  void onInit() {
    super.onInit();
    _pitchDetector = PitchDetector(audioSampleRate: 44100.0, bufferSize: _requiredSamples);
  }

  Future<void> toggleListening() async {
    if (isListening.value) {
      await stopListening();
    } else {
      await startListening();
    }
  }

  Future<void> startListening() async {
    final hasPermission = await _audioService.checkPermission();
    if (!hasPermission) {
      Get.snackbar('Erro', 'Permissão de microfone negada');
      return;
    }

    final stream = await _audioService.startStream();
    if (stream != null) {
      isListening.value = true;
      _audioBuffer.clear(); // Clear buffer on start
      stream.listen((Uint8List data) {
        _processAudio(data);
      });
    }
  }

  Future<void> stopListening() async {
    await _audioService.stop();
    isListening.value = false;
    currentTuning.value = TuningData.empty();
  }

  void _processAudio(Uint8List data) async {
    // Accumulate incoming bytes
    _audioBuffer.addAll(data);

    // Process all available full frames
    while (_audioBuffer.length >= _requiredBytes) {
      // Extract frame
      final frameBytes = Uint8List.fromList(_audioBuffer.sublist(0, _requiredBytes));
      
      // Slide buffer (keep 50% overlap for smoother detection)
      _audioBuffer.removeRange(0, _requiredBytes ~/ 2);

      final result = await _pitchDetector.getPitchFromIntBuffer(frameBytes);
      
      if (result.pitched && result.probability > 0.8) { // Added probability check for stability
        final noteInfo = NoteHelper.getNote(result.pitch);
        currentTuning.value = TuningData(
          note: noteInfo['note'],
          frequency: result.pitch,
          cents: noteInfo['cents'],
          inTune: noteInfo['inTune'],
        );
      }
    }
  }

  @override
  void onClose() {
    _audioService.dispose();
    super.onClose();
  }
}
