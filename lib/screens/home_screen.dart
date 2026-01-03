import 'package:flutter/material.dart';
import '../core/app_routes.dart';

class HomeScreenNew extends StatelessWidget {
  const HomeScreenNew({super.key});

  static const _blue = Color(0xFF2563FF);
  static const _cardBg = Color(0xFFF1F5F9);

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

              // Title + Settings
              Stack(
                alignment: Alignment.center,
                children: [
                  const Align(
                    alignment: Alignment.center,
                    child: Text(
                      'Home',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: _blue,
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: IconButton(
                      onPressed: () =>
                          Navigator.pushNamed(context, AppRoutes.settings),
                      icon: const Icon(Icons.settings,
                          color: _blue, size: 20),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 28),

              const Text(
                'Choose a prediction module',
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black),
              ),

              const SizedBox(height: 18),

              Row(
                children: [
                  Expanded(
                    child: _HomeCard(
                      title: 'Heart & Diabetes',
                      imagePath: 'assets/images/heart.jpg',
                      onTap: () => Navigator.pushNamed(
                          context, AppRoutes.selectDisease),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _HomeCard(
                      title: 'Vitamin',
                      imagePath: 'assets/images/vitamin.jpg',
                      onTap: () => Navigator.pushNamed(
                          context, AppRoutes.selectVitamin),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 22),

              SizedBox(
                width: double.infinity,
                height: 48,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: _blue,
                    side: const BorderSide(color: Color(0xFFCBD5E1)),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(28)),
                  ),
                  onPressed: () =>
                      Navigator.pushNamed(context, AppRoutes.history),
                  child: const Text(
                    'View History',
                    style:
                        TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                ),
              ),

              const Spacer(),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}

class _HomeCard extends StatelessWidget {
  const _HomeCard({
    required this.title,
    required this.imagePath,
    required this.onTap,
  });

  final String title;
  final String imagePath;
  final VoidCallback onTap;

  static const _cardBg = Color(0xFFF1F5F9);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: 120,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: _cardBg,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(imagePath, height: 62, fit: BoxFit.contain),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.black),
            ),
          ],
        ),
      ),
    );
  }
}
