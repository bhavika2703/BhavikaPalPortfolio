import 'package:flutter/material.dart';
import 'package:portfolio/utility/colors.dart';
import 'package:portfolio/widgets/header_view.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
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
    return Scaffold(
      endDrawer: Drawer(
        child: ListView(
          padding: EdgeInsets.symmetric(vertical: 40),
          children: menuItems.map((item) {
            return ListTile(
              title: Text(
                item['name']!,
                style: const TextStyle(fontSize: 18,fontWeight: FontWeight.w500),
              ),
              onTap: () {

              },
            );
          }).toList(),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            HeaderView(),
            Container(
              color: AppColors.darkNavy,
              padding: const EdgeInsets.symmetric(
                horizontal: 60,
                vertical: 100,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    flex: 1,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Hi, I’m",
                          style: TextStyle(fontSize: 22, color: AppColors.teal),
                        ),
                        Text(
                          "Bhavika",
                          style: TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                            color: AppColors.white,
                          ),
                        ),
                        Text(
                          "I build scalable and beautiful Flutter apps.",
                          style: TextStyle(
                            fontSize: 20,
                            color: AppColors.darkGray,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 30),
                        Row(
                          children: [
                            Flexible(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.teal,
                                  foregroundColor: AppColors.darkNavy,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 20,
                                    vertical: 12,
                                  ),
                                ),
                                onPressed: () {
                                  // Scroll to Projects
                                },
                                child: const Text("View My Work"),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Flexible(
                              child: OutlinedButton(
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: AppColors.teal,
                                  side: BorderSide(color: AppColors.teal),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 20,
                                    vertical: 12,
                                  ),
                                ),
                                onPressed: () {
                                  // Scroll to Contact
                                },
                                child: const Text("Contact Me"),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Flexible( flex: 1,child: Image.asset("assets/profile.png", height: 300)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
