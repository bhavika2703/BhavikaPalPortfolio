import 'package:flutter/material.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final projects = [
      {"title": "Cattle Insurance App", "desc": "AI-powered cattle image detection with local + server storage."},
      {"title": "Mahakumbh Utility App", "desc": "Interactive maps, calendar, notifications, real-time alerts."},
      {"title": "E-commerce App", "desc": "Multi-store app with Stripe payment gateway integration."},
    ];

    return Wrap (
      spacing: 20,
      runSpacing: 20,
      alignment: WrapAlignment.center,
      children: projects.map((p) {
        return SizedBox(
          width: 300,
          child: Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            elevation: 4,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(p["title"]!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  const SizedBox(height: 8),
                  Text(p["desc"]!, style: const TextStyle(fontSize: 14, height: 1.4)),
                  const SizedBox(height: 12),
                  ElevatedButton(onPressed: () {}, child: const Text("View More"))
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
