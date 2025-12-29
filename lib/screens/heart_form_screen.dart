import 'dart:math';
import 'package:flutter/material.dart';
import '../core/app_routes.dart';
import '../models/prediction_entry.dart';
import '../services/history_service.dart';

class HeartFormScreen extends StatefulWidget {
  const HeartFormScreen({super.key});
  @override
  State<HeartFormScreen> createState() => _HeartFormScreenState();
}

class _HeartFormScreenState extends State<HeartFormScreen> {
  final _form = GlobalKey<FormState>();

  final age = TextEditingController(text: '30');
  final systolic = TextEditingController(text: '120');
  final diastolic = TextEditingController(text: '80');
  final heartRate = TextEditingController(text: '72');
  final cholesterol = TextEditingController(text: '180');
  final exerciseHours = TextEditingController(text: '4');
  final stress = TextEditingController(text: '3');

  bool smoking = false;
  bool familyHistory = false;
  bool alcohol = false;

  String gender = 'Male';

  static const _blue = Color(0xFF2563FF);
  static const _fill = Color(0xFFEFF6FF);

  String _riskLabel(int p) => p >= 70 ? 'High' : (p >= 40 ? 'Medium' : 'Low');
  String _rec(String label) {
    if (label == 'High') return 'Please consult a doctor as soon as possible.';
    if (label == 'Medium') return 'Consider lifestyle improvements and regular checkups.';
    return 'Keep healthy habits and monitor regularly.';
  }

  Future<void> _predict() async {
    if (!(_form.currentState?.validate() ?? false)) return;

    final base = int.tryParse(age.text) ?? 30;
    int pct = min(100, max(0, (base + (smoking ? 20 : 0) + (familyHistory ? 15 : 0) + (alcohol ? 10 : 0))));
    pct = min(100, max(0, pct + Random().nextInt(15) - 7));

    final label = _riskLabel(pct);
    final entry = PredictionEntry(
      type: 'Heart Disease',
      date: DateTime.now().toString().substring(0, 16),
      percent: pct,
      label: label,
      recommendation: _rec(label),
    );

    await HistoryService.add(entry);

    if (!mounted) return;
    Navigator.pushNamed(context, AppRoutes.result, arguments: entry.toJson());
  }

  String? _req(String? v) => (v == null || v.trim().isEmpty) ? 'Required' : null;

  InputDecoration _dec({required String hint}) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: _fill,
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: _blue, width: 1.2),
      ),
    );
  }

  Widget _label(String t) => Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Text(t, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
      );

  Widget _field({required TextEditingController c}) => SizedBox(
        height: 36,
        child: TextFormField(
          controller: c,
          keyboardType: TextInputType.number,
          validator: _req,
          decoration: _dec(hint: c.text),
        ),
      );

  Widget _switchRow(String title, bool value, ValueChanged<bool> onChanged) {
    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: Row(
        children: [
          Expanded(
            child: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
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

  Widget _radio(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        children: [
          Transform.scale(
            scale: 0.95,
            child: Radio<String>(
              value: value,
              groupValue: gender,
              onChanged: (v) => setState(() => gender = v ?? 'Male'),
              activeColor: _blue,
            ),
          ),
          Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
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
          child: Form(
            key: _form,
            child: Column(
              children: [
                const SizedBox(height: 18),

                // Back + Title + Settings icon (مثل فيقما)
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
                      'Heart Disease Prediction',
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
                      _label('Age'),
                      _field(c: age),

                      const SizedBox(height: 10),
                      _label('Systolic Blood Pressure'),
                      _field(c: systolic),

                      const SizedBox(height: 10),
                      _label('Diastolic Blood Pressure'),
                      _field(c: diastolic),

                      const SizedBox(height: 10),
                      _label('Heart Rate'),
                      _field(c: heartRate),

                      const SizedBox(height: 10),
                      _label('Cholesterol'),
                      _field(c: cholesterol),

                      const SizedBox(height: 10),
                      _label('Exercise Hours Per Week'),
                      _field(c: exerciseHours),

                      const SizedBox(height: 10),
                      _label('Stress Level'),
                      _field(c: stress),

                      const SizedBox(height: 8),
                      _switchRow('Smoking', smoking, (v) => setState(() => smoking = v)),
                      _switchRow('Family History', familyHistory, (v) => setState(() => familyHistory = v)),
                      _switchRow('Alcohol', alcohol, (v) => setState(() => alcohol = v)),

                      const SizedBox(height: 14),
                      const Text('Gender', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                      _radio('Male', 'Male'),
                      _radio('Fmale', 'Female'),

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
                      'Predict Heart Disease',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                    ),
                  ),
                ),

                const SizedBox(height: 22),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
