import 'package:flutter/material.dart';
import '../core/app_routes.dart';

class SelectDiseaseScreen extends StatelessWidget {
  const SelectDiseaseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Widget item({required String title, required String img, required VoidCallback onTap}) {
      return InkWell(
        onTap: onTap,
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Image.asset(img, width: 64, height: 64, errorBuilder: (_, __, ___) => const Icon(Icons.favorite, size: 48)),
                const SizedBox(width: 12),
                Expanded(child: Text(title, style: const TextStyle(fontWeight: FontWeight.w900))),
                const Icon(Icons.chevron_right),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Select Disease')),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            item(
              title: 'Heart Disease Prediction',
              img: 'assets/images/heart.jpg',
              onTap: () => Navigator.pushNamed(context, AppRoutes.heartForm),
            ),
            item(
              title: 'Diabetes Prediction',
              img: 'assets/images/diabetes.png',
              onTap: () => Navigator.pushNamed(context, AppRoutes.diabetesForm),
            ),
          ],
        ),
      ),
    );
  }
}
