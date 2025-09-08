import 'package:flutter/material.dart';
import 'package:portfolio/utility/colors.dart';
import 'package:portfolio/widgets/hover_menu.dart';

class HeaderView extends StatefulWidget {
  const HeaderView({super.key});

  @override
  State<HeaderView> createState() => _HeaderViewState();
}

class _HeaderViewState extends State<HeaderView> {
  bool isMenuOpen = false;
  final menuItems = [
    {'name': 'About', 'key': 'about'},
    {'name': 'Projects', 'key': 'projects'},
    {'name': 'Experience', 'key': 'experience'},
    {'name': 'Education', 'key': 'education'},
    {'name': 'Skills', 'key': 'skills'},
    {'name': 'Resume', 'key': 'resume'},
    {'name': 'Contact', 'key': 'contact'},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTitle(),
          Row(
            children: menuItems.map((item) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
                child: HoverMenuItem(
                  title: item['name']!,
                  onTap: () {
                    // Add your scroll-to-section logic here
                  },
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildTitle() {
    return GestureDetector(
      onTap: () {
        // Scroll to Home Section (if needed)
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Bhavika",
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: AppColors.softBlue ,
              letterSpacing: 1.2,
            ),
          ),
          Text(
            "Flutter Developer",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: AppColors.softBlack,
              letterSpacing: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
