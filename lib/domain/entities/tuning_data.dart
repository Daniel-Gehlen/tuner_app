class TuningData {
  final String note;
  final double frequency;
  final double cents;
  final bool inTune;

  TuningData({
    required this.note,
    required this.frequency,
    required this.cents,
    required this.inTune,
  });

  factory TuningData.empty() => TuningData(
        note: '-',
        frequency: 0.0,
        cents: 0.0,
        inTune: false,
      );
}
