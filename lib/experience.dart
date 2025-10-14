import 'package:flutter/material.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final experiences = [
      {
        "role": "Flutter Developer",
        "company": "Insignia Consultancy Solution",
        "date": "Jan 2024 - Dec 2024",
        "details": [
          "Developed AI-powered cattle insurance app (camera + ML Kit).",
          "Built Mahakumbh Utility app with maps, notifications, news."
        ]
      },
      {
        "role": "Flutter Developer",
        "company": "ThinkTrek Solutions",
        "date": "Aug 2023 - Dec 2023",
        "details": [
          "Created multi-store e-commerce app with Stripe integration.",
          "Implemented seller product upload & customer cart flow."
        ]
      },
      {
        "role": "Junior Flutter Developer",
        "company": "Punji Makers",
        "date": "Jan 2021 - Jul 2023",
        "details": [
          "Built chat app with threads, events, tasks & reminders.",
          "Designed responsive UI using Flutter & BLoC."
        ]
      }
    ];

    final isMobile = MediaQuery.of(context).size.width < 700;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          "Experience",
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 30),

        // Timeline
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1000),
            child: Stack(
              children: [
                // Vertical Line
                Positioned.fill(
                  child: Align(
                    alignment: Alignment.center,
                    child: Container(width: 2, color: Colors.grey.shade300),
                  ),
                ),

                Column(
                  children: List.generate(experiences.length, (index) {
                    final exp = experiences[index];
                    final bool isLeft = !isMobile && index.isEven;

                    return Container(
                      margin: const EdgeInsets.symmetric(vertical: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (!isMobile && isLeft) Expanded(child: _buildCard(exp)),
                          if (!isMobile)
                            const SizedBox(width: 40),

                          // Timeline Dot
                          Container(
                            height: 20,
                            width: 20,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.blueAccent,
                              border: Border.all(color: Colors.white, width: 3),
                            ),
                          ),

                          if (!isMobile) const SizedBox(width: 40),
                          Expanded(child: !isLeft || isMobile ? _buildCard(exp) : const SizedBox()),
                        ],
                      ),
                    );
                  }),
                )
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCard(Map<String, dynamic> exp) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("${exp["role"]} – ${exp["company"]}",
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 4),
            Text(exp["date"].toString(), style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 8),
            ...List.generate(
              (exp["details"] as List).length,
                  (i) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Text("• ${(exp["details"] as List)[i]}"),
              ),
            )
          ],
        ),
      ),
    );
  }
}
