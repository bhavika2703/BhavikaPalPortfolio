import 'package:flutter/material.dart';
import 'package:portfolio/resume_screen.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text("Let's Connect!", style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 20),
        Wrap(
          spacing: 20,
          children: [
            ElevatedButton.icon(
              onPressed: () => _launchURL("mailto:bhavikapal02@gmail.com"),
              icon: const Icon(Icons.email),
              label: const Text("Email"),
            ),
            ElevatedButton.icon(
              onPressed: () => _launchURL("https://linkedin.com/in/bhavika2703"),
              icon: const Icon(Icons.link),
              label: const Text("LinkedIn"),
            ),
            ElevatedButton.icon(
              onPressed: () => _launchURL("https://github.com/bhavika2703"),
              icon: const Icon(Icons.code),
              label: const Text("GitHub"),
            ),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder:(context) {
                  return ResumeScreen();
                },));
              },
              icon: const Icon(Icons.picture_as_pdf),
              label: const Text("Resume"),
            ),
          ],
        ),
      ],
    );
  }
}
