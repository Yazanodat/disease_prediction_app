import 'dart:math';
import 'package:flutter/material.dart';
import '../core/app_routes.dart';
import '../models/prediction_entry.dart';
import '../services/history_service.dart';

class VitaminB12FormScreen extends StatefulWidget {
  const VitaminB12FormScreen({super.key});
  @override
  State<VitaminB12FormScreen> createState() => _VitaminB12FormScreenState();
}

class _VitaminB12FormScreenState extends State<VitaminB12FormScreen> {
  bool fatigue = false;
  bool dizziness = false;
  bool numbness = false;
  bool tingling = false;
  bool memoryLoss = false;
  bool pallor = false;
  bool smoothTongue = false;
  bool moodChanges = false;
  bool shortnessOfBreath = false;
  bool headache = false;
  bool mouthUlcers = false;
  bool lossOfAppetite = false;

  String _riskLabel(int p) => p >= 70 ? 'High' : (p >= 40 ? 'Medium' : 'Low');
  String _rec(String label) {
    if (label == 'High') return 'Consider lab test and consult a doctor.';
    if (label == 'Medium') return 'Monitor symptoms and improve nutrition.';
    return 'Low risk. Maintain balanced diet.';
  }

  Future<void> _predict() async {
    int score = 0;
    for (final v in [
      fatigue, dizziness, numbness, tingling, memoryLoss, pallor, smoothTongue,
      moodChanges, shortnessOfBreath, headache, mouthUlcers, lossOfAppetite
    ]) {
      if (v) score += 10;
    }
    int pct = score + Random().nextInt(11) - 5;
    pct = pct.clamp(0, 100);

    final label = _riskLabel(pct);
    final entry = PredictionEntry(
      type: 'Vitamin B12',
      date: DateTime.now().toString().substring(0, 16),
      percent: pct,
      label: label,
      recommendation: _rec(label),
    );

    await HistoryService.add(entry);

    if (!mounted) return;
    Navigator.pushNamed(context, AppRoutes.result, arguments: entry.toJson());
  }

  Widget sw(String t, bool v, ValueChanged<bool> on) => SwitchListTile(title: Text(t), value: v, onChanged: on);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Vitamin B12 Form')),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          sw('Feeling Constant Fatigue or Weakness', fatigue, (x) => setState(() => fatigue = x)),
          sw('Frequent Dizziness or Lightheadedness', dizziness, (x) => setState(() => dizziness = x)),
          sw('Numbness in Hands or Feet', numbness, (x) => setState(() => numbness = x)),
          sw('Tingling Sensation in the Body', tingling, (x) => setState(() => tingling = x)),
          sw('Problems Concentrating / Memory', memoryLoss, (x) => setState(() => memoryLoss = x)),
          sw('Pale or Yellowish Skin', pallor, (x) => setState(() => pallor = x)),
          sw('Smooth or Sore Tongue', smoothTongue, (x) => setState(() => smoothTongue = x)),
          sw('Mood Changes', moodChanges, (x) => setState(() => moodChanges = x)),
          sw('Shortness of Breath', shortnessOfBreath, (x) => setState(() => shortnessOfBreath = x)),
          sw('Frequent Headaches', headache, (x) => setState(() => headache = x)),
          sw('Mouth Sores', mouthUlcers, (x) => setState(() => mouthUlcers = x)),
          sw('Loss of Appetite', lossOfAppetite, (x) => setState(() => lossOfAppetite = x)),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _predict,
              child: const Text('Predict Vitamin B12 Deficiency'),
            ),
          ),
        ],
      ),
    );
  }
}
