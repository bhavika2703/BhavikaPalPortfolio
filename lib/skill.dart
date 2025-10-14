import 'package:flutter/material.dart';
import 'package:portfolio/utility/colors.dart';

class SkillsSectionModern extends StatefulWidget {
  const SkillsSectionModern({Key? key}) : super(key: key);

  @override
  State<SkillsSectionModern> createState() => _SkillsSectionModernState();
}

class _SkillsSectionModernState extends State<SkillsSectionModern> with SingleTickerProviderStateMixin {
  final List<Map<String, dynamic>> skills = [
    {"name": "Flutter", "level": 0.95, "icon": Icons.flutter_dash},
    {"name": "Firebase", "level": 0.90, "icon": Icons.cloud},
    {"name": "BLoC / GetX", "level": 0.88, "icon": Icons.sync_alt},
    {"name": "REST APIs", "level": 0.92, "icon": Icons.http},
    {"name": "ML Kit / TFLite", "level": 0.75, "icon": Icons.camera},
    {"name": "Stripe / Razorpay", "level": 0.80, "icon": Icons.payment},
  ];

  late AnimationController _animController;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  void _onSectionVisible() {
    // call this when the section comes into view (e.g. via scroll listener)
    _animController.forward();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 700;

    return NotificationListener<ScrollNotification>(
      onNotification: (scrollInfo) {
        // optional: detect when this section scrolls into view, then trigger animation
        // if logic matches, call _onSectionVisible()
        return false;
      },
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title + subtitle
                Text(
                  "Skills & Technologies",
                  style: TextStyle(
                    fontSize: isMobile ? 28 : 36,
                    fontWeight: FontWeight.bold,
                    color: AppColors.lightNavy, // or gradient
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "What I build with",
                  style: TextStyle(
                    fontSize: isMobile ? 16 : 20,
                    color: Colors.grey.shade400,
                  ),
                ),
                const SizedBox(height: 24),
                // Skills grid / cards
                Wrap(
                  spacing: 24,
                  runSpacing: 24,
                  alignment: WrapAlignment.center,
                  children: skills.map((skill) {
                    final String name = skill["name"] ?? "";
                    final double level = (skill["level"] ?? 0.0).toDouble();
                    final IconData? icon = skill["icon"];

                    return SizedBox(
                      width: isMobile ? double.infinity : 300,
                      child: Card(
                        color: AppColors.lightNavy, // or other subtle card background
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 4,
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  if (icon != null) Icon(icon, color: AppColors.teal,),
                                  if (icon != null) const SizedBox(width: 8),
                                  Text(
                                    name,
                                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              // Animated progress bar
                              TweenAnimationBuilder<double>(
                                tween: Tween<double>(begin: 0, end: level),
                                duration: const Duration(milliseconds: 800),
                                curve: Curves.easeInOut,
                                builder: (context, value, _) {
                                  return LinearProgressIndicator(
                                    value: value,
                                    minHeight: 10,
                                    backgroundColor: Colors.grey.shade800,
                                    valueColor: AlwaysStoppedAnimation<Color>(AppColors.teal),
                                  );
                                },
                              ),
                              const SizedBox(height: 6),
                              Text(
                                "${(level * 100).toInt()}%",
                                style: const TextStyle(color: Colors.grey, fontSize: 14),
                              )
                            ],
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
