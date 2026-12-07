class DigitPrediction {
  final int digit;
  final double confidence;
  final List<double> probabilities;

  const DigitPrediction({
    required this.digit,
    required this.confidence,
    required this.probabilities,
  });

  factory DigitPrediction.fromJson(Map<String, dynamic> json) {
    final raw = json['probabilities'];

    final values = raw is List
        ? raw.map<double>((value) {
            if (value is num) return value.toDouble();
            return double.tryParse(value.toString()) ?? 0.0;
          }).toList()
        : <double>[];

    return DigitPrediction(
      digit: (json['digit'] as num).toInt(),
      confidence: (json['confidence'] as num).toDouble(),
      probabilities: values.length == 10 ? values : List<double>.filled(10, 0),
    );
  }
}
