import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import '../core/app_routes.dart';

class PredictionResultScreen extends StatelessWidget {
  const PredictionResultScreen({super.key});

  Color _riskColor(String label) {
    final l = label.toLowerCase();
    if (l.contains('high')) return const Color(0xFFE74C3C);
    if (l.contains('medium')) return const Color(0xFFF39C12);
    return const Color(0xFF2ECC71);
  }

  @override
  Widget build(BuildContext context) {
    final args = (ModalRoute.of(context)?.settings.arguments as Map?)?.cast<String, dynamic>() ?? {};
    final type = (args['type'] ?? 'Prediction').toString();
    final pct = (args['percent'] ?? 0) is int ? (args['percent'] as int) : int.tryParse(args['percent'].toString()) ?? 0;
    final label = (args['label'] ?? 'Low').toString();
    final rec = (args['recommendation'] ?? '').toString();

    final color = _riskColor(label);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Prediction Result'),
        actions: [
          IconButton(
            onPressed: () => Navigator.pushNamed(context, AppRoutes.settings),
            icon: const Icon(Icons.settings),
          )
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            children: [
              Text(type, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
              const SizedBox(height: 18),
              CircularPercentIndicator(
                radius: 120,
                lineWidth: 18,
                percent: (pct.clamp(0, 100)) / 100.0,
                animation: true,
                circularStrokeCap: CircularStrokeCap.round,
                backgroundColor: const Color(0xFFEFF2F7),
                progressColor: color,
                center: Text('$pct%', style: const TextStyle(fontSize: 46, fontWeight: FontWeight.w900)),
              ),
              const SizedBox(height: 14),
              Text(label, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: color)),
              const SizedBox(height: 18),
              Align(
                alignment: Alignment.centerLeft,
                child: Text('Recommendation:', style: TextStyle(fontWeight: FontWeight.w900, color: color)),
              ),
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F6FF),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(rec.isEmpty ? 'No recommendation.' : rec),
              ),
              const Spacer(),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pushNamed(context, AppRoutes.history),
                      child: const Text('View History'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Try Again'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              const Text(
                'This result is for informational purposes only and does not replace medical advice.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 11),
              )
            ],
          ),
        ),
      ),
    );
  }
}
