import 'package:flutter/material.dart';
import '../core/app_routes.dart';

class VitaminSelectScreen extends StatelessWidget {
  const VitaminSelectScreen({super.key});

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
                    'Vitamin Prediction',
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

              // Doctor logo
              SizedBox(
                height: 170,
                child: Image.asset('assets/images/logo.jpg', fit: BoxFit.contain),
              ),

              const SizedBox(height: 34),

              const Text(
                'Vitamin B12',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: _blue,
                  fontFamily: 'cursive',
                ),
              ),

              const SizedBox(height: 16),

              // B12 image
              Image.asset(
                'assets/images/b12.jpg',
                height: 210,
                fit: BoxFit.contain,
              ),

              const SizedBox(height: 34),

              InkWell(
                onTap: () => Navigator.pushNamed(context, AppRoutes.b12Form),
                child: const Text(
                  'Check Vitamin B12 Deficiency Risk',
                  style: TextStyle(
                    fontSize: 14,
                    color: _blue,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'cursive',
                  ),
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

