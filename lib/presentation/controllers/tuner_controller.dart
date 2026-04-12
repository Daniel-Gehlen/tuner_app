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

  @override
  void onInit() {
    super.onInit();
    _pitchDetector = PitchDetector(audioSampleRate: 44100.0, bufferSize: _requiredSamples);
  }

  Future<void> toggle() async {
    if (isListening.value) {
      await stop();
    } else {
      await start();
    }
  }

  Future<void> start() async {
    final hasPermission = await _audio.authorize();
    if (!hasPermission) {
      Get.snackbar('Erro', 'Permissão de microfone negada');
      return;
    }

    final stream = await _audio.start();
    if (stream != null) {
      isListening.value = true;
      _buffer.clear(); 
      stream.listen((Uint8List data) {
        _processAudio(data);
      });
    }
  }

  Future<void> stop() async {
    await _audio.stop();
    isListening.value = false;
    tuning.value = Tuning.empty();
  }

  void _processAudio(Uint8List data) async {
    _buffer.addAll(data);

    while (_buffer.length >= _requiredBytes) {
      final frameBytes = Uint8List.fromList(_buffer.sublist(0, _requiredBytes));
      _buffer.removeRange(0, _requiredBytes ~/ 2);

      final result = await _pitchDetector.getPitchFromIntBuffer(frameBytes);
      
      if (result.pitched && result.probability > 0.8) { 
        tuning.value = NoteHelper.process(result.pitch);
      }
    }
  }

  @override
  void onClose() {
    _audio.dispose();
    super.onClose();
  }
}
