import 'package:flutter/material.dart';
import '../core/app_routes.dart';

class VitaminSelectScreen extends StatelessWidget {
  const VitaminSelectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Vitamin Prediction')),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            const SizedBox(height: 10),
            Image.asset('assets/images/b12.jpg', height: 160, errorBuilder: (_, __, ___) => const Icon(Icons.bloodtype, size: 120)),
            const SizedBox(height: 14),
            const Text('Vitamin B12', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, AppRoutes.b12Form),
                child: const Text('Check Vitamin B12 Risk'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
