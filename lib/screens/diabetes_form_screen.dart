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

  final age = TextEditingController(text: '30');
  final bloodPressure = TextEditingController(text: '120');
  final glucose = TextEditingController(text: '90');
  final insulin = TextEditingController(text: '80');
  final height = TextEditingController(text: '170');
  final weight = TextEditingController(text: '70');

  bool smoking = false;
  bool familyHistory = false;
  bool physicalActivity = true;
  String gender = 'Male';

  String _riskLabel(int p) => p >= 70 ? 'High' : (p >= 40 ? 'Medium' : 'Low');
  String _rec(String label) {
    if (label == 'High') return 'Please consult a doctor as soon as possible.';
    if (label == 'Medium') return 'Monitor glucose and maintain healthy lifestyle.';
    return 'Keep healthy habits and regular checks.';
  }

  Future<void> _predict() async {
    if (!(_form.currentState?.validate() ?? false)) return;

    int pct = 0;
    pct += (int.tryParse(age.text) ?? 30) ~/ 2;
    pct += (int.tryParse(glucose.text) ?? 90) ~/ 4;
    if (smoking) pct += 10;
    if (familyHistory) pct += 15;
    if (!physicalActivity) pct += 10;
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

  InputDecoration _dec(String label) => InputDecoration(labelText: label, border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)));
  String? _req(String? v) => (v == null || v.trim().isEmpty) ? 'Required' : null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Diabetes Form')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Form(
            key: _form,
            child: ListView(
              children: [
                TextFormField(controller: age, keyboardType: TextInputType.number, decoration: _dec('Age'), validator: _req),
                const SizedBox(height: 10),
                TextFormField(controller: bloodPressure, keyboardType: TextInputType.number, decoration: _dec('Blood Pressure'), validator: _req),
                const SizedBox(height: 10),
                TextFormField(controller: glucose, keyboardType: TextInputType.number, decoration: _dec('Blood Glucose Level'), validator: _req),
                const SizedBox(height: 10),
                TextFormField(controller: insulin, keyboardType: TextInputType.number, decoration: _dec('Insulin Level'), validator: _req),
                const SizedBox(height: 10),
                TextFormField(controller: height, keyboardType: TextInputType.number, decoration: _dec('Height (cm)'), validator: _req),
                const SizedBox(height: 10),
                TextFormField(controller: weight, keyboardType: TextInputType.number, decoration: _dec('Weight (kg)'), validator: _req),
                const SizedBox(height: 10),

                SwitchListTile(title: const Text('Smoking'), value: smoking, onChanged: (v) => setState(() => smoking = v)),
                SwitchListTile(title: const Text('Family History'), value: familyHistory, onChanged: (v) => setState(() => familyHistory = v)),
                SwitchListTile(title: const Text('Physical Activity'), value: physicalActivity, onChanged: (v) => setState(() => physicalActivity = v)),

                const SizedBox(height: 10),
                const Text('Gender', style: TextStyle(fontWeight: FontWeight.w900)),
                RadioListTile(title: const Text('Male'), value: 'Male', groupValue: gender, onChanged: (v) => setState(() => gender = v.toString())),
                RadioListTile(title: const Text('Female'), value: 'Female', groupValue: gender, onChanged: (v) => setState(() => gender = v.toString())),

                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(onPressed: _predict, child: const Text('Predict Diabetes')),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
