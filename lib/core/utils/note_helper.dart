import 'dart:math';
import 'package:tuner_app/domain/entities/tuning_data.dart';

class NoteHelper {
  static const List<String> _noteNames = [
    'C', 'C#', 'D', 'D#', 'E', 'F', 'F#', 'G', 'G#', 'A', 'A#', 'B'
  ];

  static Tuning process(double frequency) {
    if (frequency <= 0) return Tuning.empty();

    // Calculate MIDI note number
    double midiNote = 12 * (log(frequency / 440) / log(2)) + 69;
    int roundedNote = midiNote.round();
    
    double cents = (midiNote - roundedNote) * 100;
    String noteName = _noteNames[roundedNote % 12];
    
    return Tuning(
      note: noteName,
      frequency: frequency,
      cents: cents,
      inTune: cents.abs() < 5,
    );
  }
}
