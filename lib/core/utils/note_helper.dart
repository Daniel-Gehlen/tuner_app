import 'dart:math';

class NoteHelper {
  static const List<String> _noteNames = [
    'C', 'C#', 'D', 'D#', 'E', 'F', 'F#', 'G', 'G#', 'A', 'A#', 'B'
  ];

  static Map<String, dynamic> getNote(double frequency) {
    if (frequency <= 0) return {'note': '-', 'cents': 0.0};

    // Calculate MIDI note number
    // n = 12 * log2(f / 440) + 69
    double midiNote = 12 * (log(frequency / 440) / log(2)) + 69;
    int roundedNote = midiNote.round();
    
    double cents = (midiNote - roundedNote) * 100;
    String noteName = _noteNames[roundedNote % 12];
    
    // Add octave if needed (optional for this simple app)
    // int octave = (roundedNote / 12).floor() - 1;
    
    return {
      'note': noteName,
      'cents': cents,
      'inTune': cents.abs() < 5, // Threshold for "in tune"
    };
  }
}
