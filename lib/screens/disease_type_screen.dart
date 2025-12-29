import 'package:flutter/material.dart';
import '../core/app_routes.dart';

class DiseaseTypeScreen extends StatelessWidget {
  const DiseaseTypeScreen({super.key});

  static const _blue = Color(0xFF2563FF);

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
                    'Select Disease',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: _blue,
                      fontFamily: 'cursive', // لو عندك خط فيقما استبدله هنا
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: IconButton(
                      onPressed: () => Navigator.pushNamed(context, AppRoutes.settings),
                      icon: const Icon(Icons.settings, color: _blue, size: 20),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 22),

              // Doctor logo
              SizedBox(
                height: 170,
                child: Image.asset(
                  'assets/images/doctor.jpg',
                  fit: BoxFit.contain,
                ),
              ),

              const SizedBox(height: 28),

              const Text(
                'Choose A Disease',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: _blue,
                  fontFamily: 'cursive', // لو عندك خط فيقما استبدله هنا
                ),
              ),

              const SizedBox(height: 26),

              // Heart
              InkWell(
                onTap: () => Navigator.pushNamed(context, AppRoutes.heartForm),
                child: Column(
                  children: [
                    const Text(
                      'Heart Disease',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: _blue,
                        fontFamily: 'cursive',
                      ),
                    ),
                    const SizedBox(height: 14),
                    Image.asset(
                      'assets/images/heart.jpg',
                      height: 150,
                      fit: BoxFit.contain,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 34),

              // Diabetes
              InkWell(
                onTap: () => Navigator.pushNamed(context, AppRoutes.diabetesForm),
                child: Column(
                  children: [
                    const Text(
                      'Diabetes',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: _blue,
                        fontFamily: 'cursive',
                      ),
                    ),
                    const SizedBox(height: 14),
                    Image.asset(
                      'assets/images/diabetes.jpg',
                      height: 150,
                      fit: BoxFit.contain,
                    ),
                  ],
                ),
              ),

              const Spacer(),
              const SizedBox(height: 18),
            ],
          ),
        ),
      ),
    );
  }
}
