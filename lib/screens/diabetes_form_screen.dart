import 'dart:math';
import 'package:flutter/material.dart';
import '../core/app_routes.dart';
import '../models/prediction_entry.dart';
import '../services/history_service.dart';

class DiabetesFormScreen extends StatefulWidget {
  const DiabetesFormScreen({super.key});
  @override
  State<DiabetesFormScreen> createState() => _DiabetesFormScreenState();
}

class _DiabetesFormScreenState extends State<DiabetesFormScreen> {
  final _form = GlobalKey<FormState>();

  // ✅ فقط العمر
  final age = TextEditingController(text: '30');

  // باقي المدخلات حذفناها من الواجهة، بس خليتهم (مش ضروري)؟ لا، شلناهم نهائي.

  bool smoking = false;
  bool familyHistory = false;
  bool physicalActivity = true; // افتراضي: نشيط
  String gender = 'Male';

  static const _blue = Color(0xFF2563FF);
  static const _fill = Color(0xFFEFF6FF);

  String _riskLabel(int p) => p >= 70 ? 'High' : (p >= 40 ? 'Medium' : 'Low');
  String _rec(String label) {
    if (label == 'High') return 'Please consult a doctor as soon as possible.';
    if (label == 'Medium') return 'Monitor glucose and maintain healthy lifestyle.';
    return 'Keep healthy habits and regular checks.';
  }

  Future<void> _predict() async {
    if (!(_form.currentState?.validate() ?? false)) return;

    int pct = 0;

    // ✅ الحساب صار يعتمد على العمر + سويتشات (بسيط)
    final a = int.tryParse(age.text) ?? 30;
    pct += (a ~/ 2); // العمر يرفع الخطر شوي

    if (smoking) pct += 12;
    if (familyHistory) pct += 18;
    if (!physicalActivity) pct += 10;

    // تعديل بسيط عشوائي
    pct = min(100, max(0, pct + Random().nextInt(15) - 7));

    final label = _riskLabel(pct);
    final entry = PredictionEntry(
      type: 'Diabetes',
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
  void dispose() {
    age.dispose();
    super.dispose();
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

                // Back + Title + Settings icon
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
                      'Diabetes Prediction',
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
                      // ✅ بس العمر
                      _label('Age'),
                      _field(c: age),

                      // اختياري: خليه مثل ما هو (سويتشات + جندر)
                      _switchRow('Smoking', smoking, (v) => setState(() => smoking = v)),
                      _switchRow('Family History', familyHistory, (v) => setState(() => familyHistory = v)),
                      _switchRow('Physical Activity', physicalActivity, (v) => setState(() => physicalActivity = v)),

                      const SizedBox(height: 14),
                      const Text('Gender', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                      _radio('Male', 'Male'),
                      _radio('Female', 'Female'),

                      const SizedBox(height: 18),
                    ],
                  ),
                ),

                // Bottom button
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
                      'Predict Diabetes',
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
