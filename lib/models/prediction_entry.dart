class PredictionEntry {
  final String type;
  final String date;
  final int percent;
  final String label;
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

  factory PredictionEntry.fromJson(Map<String, dynamic> json) {
    return PredictionEntry(
      type: json['type'] ?? '',
      date: json['date'] ?? '',
      percent: json['percent'] ?? 0,
      label: json['label'] ?? '',
      recommendation: json['recommendation'] ?? '',
    );
  }
}
