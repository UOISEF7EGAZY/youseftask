
import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';

import 'package:youseftask/Reusable widgets/AppColors.dart';
import 'package:youseftask/Reusable widgets/AboutPage.dart';
import 'package:youseftask/Reusable widgets/ContactTile.dart';
import 'package:youseftask/Reusable widgets/InfoCard.dart';
import 'package:youseftask/Reusable widgets/SkillChip.dart';

class Student extends StatefulWidget {
  const Student({super.key});

  @override
  State<Student> createState() => _StudentState();
}

class _StudentState extends State<Student> {
  void _snack(String msg) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(msg)),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kBg,

      appBar: AppBar(
        backgroundColor: AppColors.kBlue,
        foregroundColor: Colors.white,
        leading: Builder(
          builder: (ctx) => IconButton(
            icon: const Icon(Ionicons.menu, size: 28),
            onPressed: () => Scaffold.of(ctx).openDrawer(),
          ),
        ),
        title: const Text(
          'My Profile',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 22,
          ),
        ),
      ),

      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: AppColors.kBlue),
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  'Student',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                  ),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Ionicons.person, color: AppColors.kBlue),
              title: const Text('My Profile'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(
                Ionicons.information_circle_outline,
                color: AppColors.kBlue,
              ),
              title: const Text('About Me'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const AboutPage(),
                  ),
                );
              },
            ),
          ],
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [












































































































































































































































































































































































            // Avatar
            Container(
              width: 150,
              height: 150,
              decoration: const BoxDecoration(
                color: Color(0xFFBFD7FB),
                shape: BoxShape.circle,
              ),
              child: ClipOval(
                child: Image.asset(
                  'assets/images/photo_2026-12-05_10-51-44.jpg',
                  width: 150,
                  height: 150,
                  fit: BoxFit.contain,
                ),
              ),
            ),

            const SizedBox(height: 18),

            const Text(
              'yousef ibrahim',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: AppColors.kDark,
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              'Computer Science Department',
              style: TextStyle(
                fontSize: 16,
                color: AppColors.kGrey,
              ),
            ),

            const SizedBox(height: 12),

            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 22,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                color: AppColors.kLightBlue,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                '4th Year',
                style: TextStyle(
                  color: AppColors.kBlue,
                  fontSize: 16,
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Contact Information
            InfoCard(
              icon: Ionicons.person,
              iconColor: AppColors.kBlue,
              title: 'Contact Information',
              child: Column(
                children: [
                  ContactTile(
                    icon: Ionicons.mail,
                    label: 'Email',
                    value: 'example@university.edu',
                    onTap: () => _snack('Opening email app...'),
                  ),
                  const Divider(height: 1),
                  ContactTile(
                    icon: Ionicons.call,
                    label: 'Phone',
                    value: '0123456789',
                    onTap: () => _snack('Calling...'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Skills
            InfoCard(
              icon: Ionicons.star_outline,
              iconColor: const Color(0xFF3D5AFE),
              title: 'Skills',
              child: Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  SkillChip(
                    icon: Icons.flutter_dash,
                    color: const Color(0xFF13B9FD),
                    label: 'Flutter',
                    onTap: () => _snack('Skill: Flutter'),
                  ),
                  SkillChip(
                    icon: Ionicons.logo_python,
                    color: const Color(0xFF3776AB),
                    label: 'Python',
                    onTap: () => _snack('Skill: Python'),
                  ),
                  SkillChip(
                    icon: Ionicons.color_palette,
                    color: const Color(0xFF7C3AED),
                    label: 'UI Design',
                    onTap: () => _snack('Skill: UI Design'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // About Me Button
            SizedBox(
              width: 260,
              height: 54,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.kBlue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                icon: const Icon(
                  Ionicons.person_outline,
                  size: 22,
                ),
                label: const Text(
                  'About Me',
                  style: TextStyle(fontSize: 18),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const AboutPage(),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
