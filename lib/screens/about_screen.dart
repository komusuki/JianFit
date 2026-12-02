import 'package:flutter/material.dart';

// Settings > About us: who made JianFit.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static const creators = [
    'Kyle Guintu',
    'John Dale Bas',
    'Juan Paolo Miguel Tengco',
  ];

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('About us')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('JianFit', style: text.headlineMedium),
          const SizedBox(height: 4),
          const Text(
            'A camera-based coach that counts your reps and corrects your '
            'form at home, right on your phone.',
          ),
          const SizedBox(height: 24),
          Text('Created by', style: text.titleMedium),
          for (final name in creators)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.person_outline),
              title: Text(name),
            ),
          const SizedBox(height: 8),
          const Text(
            'Bachelor of Science in Computer Science, '
            'specialization in Data Science',
          ),
          Text(
            'iACADEMY Nexus',
            style: text.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
