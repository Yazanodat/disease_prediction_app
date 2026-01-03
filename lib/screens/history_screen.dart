import 'package:flutter/material.dart';
import '../core/app_routes.dart';
import '../services/history_service.dart';
import '../models/prediction_entry.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});
  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List<PredictionEntry> items = [];
  bool loading = true;

  static const _blue = Color(0xFF2563FF);

  Future<void> _load() async {
    setState(() => loading = true);
    items = await HistoryService.getAll();
    setState(() => loading = false);
  }

  @override
  void initState() {
    super.initState();
    _load();
  }

  String _prettyDate(String raw) {
    if (raw.trim().isEmpty) return '';
    // يدعم "2025-08-12 12:30" أو "2025-08-12T12:30:00"
    return raw.length >= 10 ? raw.substring(0, 10) : raw;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: loading
            ? const Center(child: CircularProgressIndicator())
            : Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    const SizedBox(height: 18),

                    // Back + Title + Settings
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
                          'History',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: _blue,
                            fontFamily: 'cursive',
                          ),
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

                    const SizedBox(height: 28),

                    // Center logo
                    SizedBox(
                      height: 170,
                      child: Image.asset(
                        'assets/images/logo.jpg',
                        fit: BoxFit.contain,
                        errorBuilder: (_, __, ___) => const Icon(Icons.history, size: 90, color: _blue),
                      ),
                    ),

                    const SizedBox(height: 26),

                    Expanded(
                      child: items.isEmpty ? _EmptyState(context) : _WithDataState(context),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _EmptyState(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 10),
        const Text(
          'No Predictions Yet\nStart A New Prediction To See Results Here',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 16,
            color: _blue,
            fontWeight: FontWeight.w700,
            fontFamily: 'cursive',
          ),
        ),
        const SizedBox(height: 34),
        SizedBox(
          width: double.infinity,
          height: 56,
          child: FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: _blue,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
            ),
            onPressed: () => Navigator.pushNamedAndRemoveUntil(context, AppRoutes.home, (_) => false),
            child: const Text(
              'Start Prediction',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, fontFamily: 'cursive'),
            ),
          ),
        ),
        const Spacer(),
        const SizedBox(height: 30),
      ],
    );
  }

  Widget _WithDataState(BuildContext context) {
    final e = items.first; // نفس تصميم الصورة: عنصر واحد ظاهر

    final bool isHigh = (e.label).toLowerCase().contains('high') || e.percent >= 70;
    final Color riskColor = isHigh ? Colors.red : _blue;

    return Column(
      children: [
        const SizedBox(height: 10),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(isHigh ? '💗' : '🩺', style: const TextStyle(fontSize: 18)),
            const SizedBox(width: 8),
            Text(
              '${e.type} Prediction',
              style: const TextStyle(
                fontSize: 16,
                color: _blue,
                fontWeight: FontWeight.w700,
                fontFamily: 'cursive',
              ),
            ),
          ],
        ),

        const SizedBox(height: 26),

        // Date row
        Row(
          children: [
            const Text(
              'Date',
              style: TextStyle(fontSize: 16, color: _blue, fontWeight: FontWeight.w700, fontFamily: 'cursive'),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Container(
                height: 28,
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(18),
                ),
                alignment: Alignment.center,
                child: Text(
                  _prettyDate(e.date),
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

        // Risk ratio row
        Row(
          children: [
            const Text(
              'Risk Ratio',
              style: TextStyle(fontSize: 16, color: _blue, fontWeight: FontWeight.w700, fontFamily: 'cursive'),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Container(
                height: 28,
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(18),
                ),
                alignment: Alignment.center,
                child: Text(
                  '${e.percent}%',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w900, color: riskColor),
                ),
              ),
            ),
          ],
        ),

        const Spacer(),

        Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 56,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: _blue,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  ),
                  onPressed: () => Navigator.pushNamed(context, AppRoutes.result, arguments: e.toJson()),
                  child: const Text(
                    'View Result',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, fontFamily: 'cursive'),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: SizedBox(
                height: 56,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: _blue,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  ),
                  onPressed: () => Navigator.pushNamedAndRemoveUntil(context, AppRoutes.home, (_) => false),
                  child: const Text(
                    'Home',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, fontFamily: 'cursive'),
                  ),
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 30),
      ],
    );
  }
}

