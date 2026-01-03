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

  static const _blue = Color(0xFF2563FF);

  String _riskLabel(int p) => p >= 70 ? 'High' : (p >= 40 ? 'Medium' : 'Low');
  String _rec(String label) {
    if (label == 'High') return 'Consider lab test and consult a doctor.';
    if (label == 'Medium') return 'Monitor symptoms and improve nutrition.';
    return 'Low risk. Maintain balanced diet.';
  }

  Future<void> _predict() async {
    int score = 0;

    for (final v in [
      fatigue,
      dizziness,
      numbness,
      tingling,
      memoryLoss,
      pallor,
      smoothTongue,
      moodChanges,
      shortnessOfBreath,
      headache,
      mouthUlcers,
      lossOfAppetite,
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

  Widget _switchRow(String title, bool value, ValueChanged<bool> onChanged) {
    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: _blue,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 18),

              // Back + Title + Settings (نفس ستايل باقي الشاشات)
              Stack(
                alignment: Alignment.center,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back_ios_new, size: 20),
                    ),
                  ),
                  const Text(
                    'Vitamin B12 Prediction',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: _blue),
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: IconButton(
                      onPressed: () => Navigator.pushNamed(context, AppRoutes.settings),
                      icon: const Icon(Icons.settings, size: 20, color: _blue),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              Expanded(
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    _switchRow('Feeling Constant Fatigue or Weakness', fatigue, (x) => setState(() => fatigue = x)),
                    _switchRow('Frequent Dizziness or Lightheadedness', dizziness, (x) => setState(() => dizziness = x)),
                    _switchRow('Numbness in Hands or Feet', numbness, (x) => setState(() => numbness = x)),
                    _switchRow('Tingling Sensation in the Body', tingling, (x) => setState(() => tingling = x)),
                    _switchRow('Problems Concentrating / Memory', memoryLoss, (x) => setState(() => memoryLoss = x)),
                    _switchRow('Pale or Yellowish Skin', pallor, (x) => setState(() => pallor = x)),
                    _switchRow('Smooth or Sore Tongue', smoothTongue, (x) => setState(() => smoothTongue = x)),
                    _switchRow('Mood Changes', moodChanges, (x) => setState(() => moodChanges = x)),
                    _switchRow('Shortness of Breath', shortnessOfBreath, (x) => setState(() => shortnessOfBreath = x)),
                    _switchRow('Frequent Headaches', headache, (x) => setState(() => headache = x)),
                    _switchRow('Mouth Sores', mouthUlcers, (x) => setState(() => mouthUlcers = x)),
                    _switchRow('Loss of Appetite', lossOfAppetite, (x) => setState(() => lossOfAppetite = x)),
                    const SizedBox(height: 18),
                  ],
                ),
              ),

              SizedBox(
                width: double.infinity,
                height: 56,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: _blue,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  ),
                  onPressed: _predict,
                  child: const Text(
                    'Predict Vitamin B12',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                  ),
                ),
              ),

              const SizedBox(height: 22),
            ],
          ),
        ),
      ),
    );
  }
}

