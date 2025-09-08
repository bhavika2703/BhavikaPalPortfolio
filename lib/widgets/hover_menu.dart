import 'package:flutter/material.dart';
import 'package:portfolio/utility/colors.dart';

class HoverMenuItem extends StatefulWidget {
  final String title;
  final VoidCallback onTap;

  const HoverMenuItem({super.key, required this.title, required this.onTap});

  @override
  State<HoverMenuItem> createState() => _HoverMenuItemState();
}

class _HoverMenuItemState extends State<HoverMenuItem> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 200),
          style: TextStyle(
            fontSize: 16,
            color: isHovered ? AppColors.softBlue : AppColors.black,
            fontWeight: isHovered ? FontWeight.bold : FontWeight.normal,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(widget.title),
              AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                margin: const EdgeInsets.only(top: 4),
                height: 2,
                width: isHovered ? 20 : 0,
                color: Colors.blue,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
