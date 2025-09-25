import 'package:flutter/material.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> skills = [
      {"name": "Flutter", "level": 0.95},
      {"name": "Firebase", "level": 0.90},
      {"name": "BLoC / GetX", "level": 0.88},
      {"name": "REST APIs", "level": 0.92},
      {"name": "ML Kit / TFLite", "level": 0.75},
      {"name": "Stripe / Razorpay", "level": 0.80},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Skills", style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 20),
        Column(
          children: skills.map((skill) {
            final String name = (skill["name"] ?? "").toString();
            final double level = (skill["level"] ?? 0.0).toDouble();

            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: const TextStyle(fontWeight: FontWeight.w500)),
                  const SizedBox(height: 6),
                  LinearProgressIndicator(
                    value: level,
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
