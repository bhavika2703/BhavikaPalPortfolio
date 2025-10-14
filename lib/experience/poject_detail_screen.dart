import 'package:flutter/material.dart';
import 'package:portfolio/utility/colors.dart';

class ProjectDetailDialog extends StatelessWidget {
  final Map<String, dynamic> project;
  const ProjectDetailDialog({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 700;

    return Dialog(
      insetPadding: EdgeInsets.symmetric(
        horizontal: isMobile ? 8 : 100,
        vertical: isMobile ? 20 : 40,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      backgroundColor: Colors.white,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 900),
        padding: const EdgeInsets.all(24),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- Title ---
              Text(
                project["title"] ?? "",
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                project["desc"] ?? "",
                style: const TextStyle(fontSize: 16, height: 1.5, color: Colors.black54),
              ),
              const SizedBox(height: 24),

              // --- Tech Stack ---
              if (project["tech"] != null) ...[
                const Text(
                  "Technologies Used:",
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: (project["tech"] as List)
                      .map((t) => Chip(
                    label: Text(t),
                    backgroundColor: Colors.blue.shade50,
                  ))
                      .toList(),
                ),
                const SizedBox(height: 24),
              ],

              // --- Full Horizontal Screenshot Gallery ---
              if (project["images"] != null && (project["images"] as List).isNotEmpty) ...[
                const Text(
                  "Project Screenshots:",
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: isMobile ? 420 : 500, // control image height
                  width: double.infinity,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    itemCount: (project["images"] as List).length,
                    itemBuilder: (context, index) {
                      final img = (project["images"] as List)[index];
                      return Padding(
                        padding: const EdgeInsets.only(right: 20),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: AspectRatio(
                            aspectRatio: 9 / 18, // perfect mobile screenshot ratio
                            child: Image.asset(
                              img,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 30),
              ],

              // --- Buttons ---
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (project["link"] != null)
                    TextButton(
                      onPressed: () {
                        // open link using url_launcher
                      },
                      child: const Text(
                        "View on GitHub",
                        style: TextStyle(color: Colors.blueAccent),
                      ),
                    ),
                  ElevatedButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                    label:  Text("Close",style: TextStyle(color:  AppColors.darkNavy),),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.teal,
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
