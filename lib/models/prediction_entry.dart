class PredictionEntry {
  final String type; // Heart / Diabetes / Vitamin B12
  final String date; // simple string
  final int percent; // 0..100
  final String label; // Low/Medium/High
  final String recommendation;

  PredictionEntry({
    required this.type,
    required this.date,
    required this.percent,
    required this.label,
    required this.recommendation,
  });

  Map<String, dynamic> toJson() => {
        'type': type,
        'date': date,
        'percent': percent,
        'label': label,
        'recommendation': recommendation,
      };

  factory PredictionEntry.fromJson(Map<String, dynamic> json) => PredictionEntry(
        type: (json['type'] ?? '').toString(),
        date: (json['date'] ?? '').toString(),
        percent: int.tryParse((json['percent'] ?? 0).toString()) ?? 0,
        label: (json['label'] ?? '').toString(),
        recommendation: (json['recommendation'] ?? '').toString(),
      );
}
