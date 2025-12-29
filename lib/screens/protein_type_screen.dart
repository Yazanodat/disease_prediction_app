import 'package:flutter/material.dart';

import '../core/app_routes.dart';

class ProteinTypeScreen extends StatelessWidget {
  const ProteinTypeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text('Vitamins prediction'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            ListTile(
              leading: const Icon(Icons.medical_information),
              title: Text('Vitamin B12'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.b12Form);
              },
            ),
          ],
        ),
      ),
    );
  }
}

