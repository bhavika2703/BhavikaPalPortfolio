import 'package:flutter/material.dart';
import 'package:portfolio/utility/colors.dart';
import 'package:portfolio/widgets/hover_menu.dart';

class HeaderView extends StatefulWidget {
 final Function(String) onMenuTap;
  const HeaderView({super.key, required this.onMenuTap});

  @override
  State<HeaderView> createState() => _HeaderViewState();
}

class _HeaderViewState extends State<HeaderView> {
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
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 800;

        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTitle(),
              if (isMobile)
                _buildHamburgerMenu(context)
              else
                Row(
                  children: menuItems.map((item) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 12,
                      ),
                      child: HoverMenuItem(title: item['name']!, onTap: () {
                        widget.onMenuTap(item['key']!);

                      }),
                    );
                  }).toList(),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTitle() {
    return GestureDetector(
      onTap: () {},
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Bhavika",
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: AppColors.darkNavy,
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

  Widget _buildHamburgerMenu(BuildContext context) {
    return Builder(
      builder: (context) {
        return IconButton(
          icon: const Icon(Icons.menu, color: Colors.black, size: 28),
          onPressed: () {
            Scaffold.of(context).openEndDrawer();
          },
        );
      },
    );
  }
}
