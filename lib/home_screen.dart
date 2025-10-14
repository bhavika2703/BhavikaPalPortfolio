import 'package:flutter/material.dart';
import 'package:portfolio/about_screen.dart';
import 'package:portfolio/contact_screen.dart';
import 'package:portfolio/education.dart.dart';
import 'package:portfolio/experience.dart';
import 'package:portfolio/experience/project_screen.dart';
import 'package:portfolio/skill.dart';
import 'package:portfolio/utility/colors.dart';
import 'package:portfolio/widgets/header_view.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();

  final Map<String, GlobalKey> _sectionKeys = {
    'home': GlobalKey(),
    'about': GlobalKey(),
    'projects': GlobalKey(),
    'experience': GlobalKey(),
    'education': GlobalKey(),
    'skills': GlobalKey(),
    'contact': GlobalKey(),
  };

  final menuItems = [
    {'name': 'About', 'key': 'about'},
    {'name': 'Projects', 'key': 'projects'},
    {'name': 'Experience', 'key': 'experience'},
    {'name': 'Education', 'key': 'education'},
    {'name': 'Skills', 'key': 'skills'},
    {'name': 'Resume', 'key': 'resume'},
    {'name': 'Contact', 'key': 'contact'},
  ];

  void _scrollToSection(String key) {
    final context = _sectionKeys[key]!.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    }
  }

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
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
              onTap: () {},
            );
          }).toList(),
        ),
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            HeaderView(
              onMenuTap: (sectionKey) {
                _scrollToSection(sectionKey);
              },
            ),
            buildHomeView(),
            _buildSection(_sectionKeys['about']!, const AboutSection()),
            _buildSection(_sectionKeys['projects']!, const ProjectsSection()),
            _buildSection(
              _sectionKeys['experience']!,
              const ExperienceSection(),
            ),
            _buildSection(_sectionKeys['education']!, const EducationSection()),
            _buildSection(_sectionKeys['skills']!, const SkillsSectionModern()),
            _buildSection(_sectionKeys['contact']!, const ContactSection()),
          ],
        ),
      ),
    );
  }

  Container buildHomeView() {
    return Container(
      color: AppColors.darkNavy,
      padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 100),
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
         /* Flexible(
            flex: 1,
            child: Image.asset("assets/profile.png", height: 300),
          ),*/
        ],
      ),
    );
  }
}

Widget _buildSection(GlobalKey key, Widget child) {
  return Container(
    key: key,
    width: double.infinity,
    padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 20),
    child: child,
  );
}
