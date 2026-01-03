import 'package:flutter/material.dart';
import '../core/app_routes.dart';

class PredictionResultScreen extends StatelessWidget {
  const PredictionResultScreen({super.key});

  static const _blue = Color(0xFF2563FF);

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
    final label = (args['label'] ?? 'Low Risk').toString();
    final rec = (args['recommendation'] ?? '').toString();

    final riskColor = _riskColor(label);
    final percent = (pct.clamp(0, 100)) / 100.0;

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
                    'Prediction Result',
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

              const SizedBox(height: 26),

              Text(
                type,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: _blue,
                  fontFamily: 'cursive',
                ),
              ),

              const SizedBox(height: 20),

              // Ring like figma (segments)
              SizedBox(
                height: 250,
                width: 250,
                child: CustomPaint(
                  painter: _SegmentRingPainter(
                    progress: percent,
                    activeColor: riskColor,
                    inactiveColor: const Color(0xFFCBD5E1),
                  ),
                  child: Center(
                    child: Text(
                      '${pct.clamp(0, 100)}%',
                      style: const TextStyle(fontSize: 44, fontWeight: FontWeight.w900, color: Colors.black),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: riskColor,
                  fontFamily: 'cursive',
                ),
              ),

              const SizedBox(height: 16),

              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Recommendation',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: riskColor),
                ),
              ),

              const SizedBox(height: 8),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  rec.isEmpty ? 'No recommendation.' : rec,
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                ),
              ),

              const SizedBox(height: 22),

              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 54,
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: _blue,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        ),
                        onPressed: () => Navigator.pushNamed(context, AppRoutes.history),
                        child: const Text(
                          'View History',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, fontFamily: 'cursive'),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: SizedBox(
                      height: 54,
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: _blue,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        ),
                        onPressed: () => Navigator.pop(context),
                        child: const Text(
                          'Try Again',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, fontFamily: 'cursive'),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              const Text(
                'This Result Is For Informational Purposes Only\nAnd Does Not Replace Medical Advice.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 10, color: Color(0xFF64748B), fontWeight: FontWeight.w600),
              ),

              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}

class _SegmentRingPainter extends CustomPainter {
  _SegmentRingPainter({
    required this.progress,
    required this.activeColor,
    required this.inactiveColor,
  });

  final double progress; // 0..1
  final Color activeColor;
  final Color inactiveColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.shortestSide / 2) - 10;

    // segments like figma
    const int segments = 10;
    final activeSegments = (segments * progress).round().clamp(0, segments);

    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 18
      ..strokeCap = StrokeCap.butt;

    // start near top-right like screenshot
    final startAngle = -1.2; // radians
    final total = 2 * 3.141592653589793;
    final gap = 0.10; // gap between segments
    final segSweep = (total / segments) - gap;

    for (int i = 0; i < segments; i++) {
      stroke.color = i < activeSegments ? activeColor : inactiveColor;
      final a = startAngle + i * (segSweep + gap);
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        a,
        segSweep,
        false,
        stroke,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _SegmentRingPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.activeColor != activeColor ||
        oldDelegate.inactiveColor != inactiveColor;
  }
}

