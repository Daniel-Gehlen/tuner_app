class Tuning {
  final String note;
  final double frequency;
  final double cents;
  final bool inTune;

  Tuning({
    required this.note,
    required this.frequency,
    required this.cents,
    required this.inTune,
  });

  factory Tuning.empty() => Tuning(
        note: '-',
        frequency: 0.0,
        cents: 0.0,
        inTune: false,
      );
}
