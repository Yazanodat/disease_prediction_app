import 'package:flutter/material.dart';
import '../core/app_routes.dart';
import '../services/auth_service.dart';

class B12FormScreen extends StatefulWidget {
  const B12FormScreen({super.key});

  @override
  State<B12FormScreen> createState() => _B12FormScreenState();
}

class _B12FormScreenState extends State<B12FormScreen> {
  final _form = GlobalKey<FormState>();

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

  void _predict() {
    int count = 0;
    final symptoms = <String, bool>{
      'Feeling Constant Fatigue Or Weakness': fatigue,
      'Frequent Dizziness Or Lightheadedness': dizziness,
      'Numbness In Hands Or Feet': numbness,
      'Tingling Sensation In The Body': tingling,
      'Problems Or Difficulty Concentrating': memoryLoss,
      'Pale Or Yellowish Skin': pallor,
      'Smooth Or Sore Tongue': smoothTongue,
      'Mood Changes': moodChanges,
      'Shortness Of Breath': shortnessOfBreath,
      'Frequent Headaches': headache,
      'Mouth Sores': mouthUlcers,
      'Loss Of Appetite': lossOfAppetite,
    };

    for (final v in symptoms.values) {
      if (v) count++;
    }

    double risk = (count / symptoms.length) * 100;
    risk = risk.clamp(0, 100);

    final recs = <String>[
      if (count == 0) 'No clear symptoms of B12 deficiency, keep a healthy lifestyle.',
      if (count > 0 && count <= 4) 'Some mild symptoms, you may discuss them with your doctor.',
      if (count > 4) 'Many symptoms present, consider B12 lab test and medical consultation.',
    ];

    Navigator.pushNamed(
      context,
      AppRoutes.result,
      arguments: {
        'type': 'Vitamin B12',
        'risk': risk,
        'inputs': symptoms,
        'recommendations': recs,
      },
    );
  }

  Widget _row(String title, bool value, ValueChanged<bool> onChanged) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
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
    if (!AuthService.isAuthenticated) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (route) => false);
      });
      return const SizedBox.shrink();
    }

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 18),

              // Back + Title + Settings (مثل فيقما)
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

              const SizedBox(height: 10),

              Expanded(
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    _row('Feeling Constant Fatigue Or Weakness', fatigue, (v) => setState(() => fatigue = v)),
                    _row('Frequent Dizziness Or Lightheadedness', dizziness, (v) => setState(() => dizziness = v)),
                    _row('Numbness In Hands Or Feet', numbness, (v) => setState(() => numbness = v)),
                    _row('Tingling Sensation In The Body', tingling, (v) => setState(() => tingling = v)),
                    _row('Problems Or Difficulty Concentrating', memoryLoss, (v) => setState(() => memoryLoss = v)),
                    _row('Pale Or Yellowish Skin', pallor, (v) => setState(() => pallor = v)),
                    _row('Smooth Or Sore Tongue', smoothTongue, (v) => setState(() => smoothTongue = v)),
                    _row('Mood Changes', moodChanges, (v) => setState(() => moodChanges = v)),
                    _row('Shortness Of Breath', shortnessOfBreath, (v) => setState(() => shortnessOfBreath = v)),
                    _row('Frequent Headaches', headache, (v) => setState(() => headache = v)),
                    _row('Mouth Sores', mouthUlcers, (v) => setState(() => mouthUlcers = v)),
                    _row('Loss Of Appetite', lossOfAppetite, (v) => setState(() => lossOfAppetite = v)),
                    const SizedBox(height: 18),
                  ],
                ),
              ),

              SizedBox(
                width: double.infinity,
                height: 64,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: _blue,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  ),
                  onPressed: _predict,
                  child: const Text(
                    'Predict Vitamin B12\nDeficiency',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, height: 1.1),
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
