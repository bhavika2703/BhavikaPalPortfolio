import 'package:flutter/material.dart';
import 'package:portfolio/experience/poject_detail_screen.dart';
import 'package:portfolio/utility/colors.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final projects = [
      {
        "title": "Cattle Insurance App",
        "desc":
            "AI-powered cattle image detection using ML Kit with both local & cloud storage.",
        "tech": ["Flutter", "camera", "ML Kit", "REST API"],
        "images": [
          "assets/work_screenshot/insurence/catt_ins_1.jpg",
          "assets/work_screenshot/insurence/catt_ins_2.jpg",
          "assets/work_screenshot/insurence/catt_ins_3.jpg",
          "assets/work_screenshot/insurence/catt_ins_4.jpg",
          "assets/work_screenshot/insurence/catt_ins_5.jpg",
          "assets/work_screenshot/insurence/catt_ins_6.jpg",
        ],
      },
      {
        "title": "Mahakumbh Utility App",
        "desc":
            "Smart event utility app featuring maps, calendars, notifications, and real-time alerts.",
        "tech": [
          "Flutter",
          "Firebase",
          "Google Maps API",
          "Push Notifications",
        ],
        "images": [
          "assets/work_screenshot/mkm/ai snap view.jpeg",
          "assets/work_screenshot/mkm/App guide.jpeg",
          "assets/work_screenshot/mkm/calender event.jpeg",
          "assets/work_screenshot/mkm/contect view.jpeg",
          "assets/work_screenshot/mkm/create event.jpeg",
        ],
      },
      {
        "title": "Chat app",
        "desc":
            "Designed and developed a feature-rich chat app with functionalities similar to WhatsApp.",
        "tech": ["Flutter", "Firebase", "Bloc", "agora"],
        "images": [
          "assets/work_screenshot/chat/chat1.jpg",
          "assets/work_screenshot/chat/chat2.jpg",
          "assets/work_screenshot/chat/chat3.jpg",
          "assets/work_screenshot/chat/chat4.jpg",
        ],
      },
    ];

    return Wrap(
      spacing: 20,
      runSpacing: 20,
      alignment: WrapAlignment.center,
      children: projects.map((Map<String, dynamic> p) {
        return SizedBox(
          width: 300,
          height: 240,
          child: Card(
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        p["title"].toString(),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        p["desc"].toString(),
                        maxLines: 4,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 14, height: 1.4),
                      ),
                    ],
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: ElevatedButton(
                      onPressed: () {
                        showGeneralDialog(
                          context: context,
                          barrierDismissible: true,
                          barrierLabel: "View More",
                          transitionDuration: const Duration(milliseconds: 400),
                          pageBuilder: (_, __, ___) =>
                              ProjectDetailDialog(project: p),
                          transitionBuilder: (_, anim, __, child) {
                            return SlideTransition(
                              position: Tween(
                                begin: const Offset(0, 0.1),
                                end: Offset.zero,
                              ).animate(
                                CurvedAnimation(
                                  parent: anim,
                                  curve: Curves.easeOut,
                                ),
                              ),
                              child: FadeTransition(opacity: anim, child: child),
                            );
                          },
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor:AppColors.teal,

                      ),
                      child: const Text("View More",style: TextStyle(color: AppColors.darkNavy),),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );

  }
}
