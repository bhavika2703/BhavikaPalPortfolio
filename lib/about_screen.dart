import 'package:flutter/material.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Left Side: Text
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("About Me", style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 16),
              const Text(
                "I’m a passionate Flutter Developer with 3+ years of experience "
                    "building scalable and high-performance apps. I specialize in Firebase integration, "
                    "AI-powered image processing, and payment gateway integration.",
                style: TextStyle(fontSize: 16, height: 1.6),
              ),
              const SizedBox(height: 20),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  Chip(label: Text("Flutter")),
                  Chip(label: Text("Firebase")),
                  Chip(label: Text("Stripe")),
                  Chip(label: Text("Google ML Kit")),
                ],
              )
            ],
          ),
        ),
        const SizedBox(width: 40),
        // Right Side: Image or Lottie animation
        Expanded(
          child: Image.asset("assets/profile.png"),
        )
      ],
    );
  }
}
