
import 'package:flutter/material.dart';
import 'package:youseftask/Reusable widgets/AppColors.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kBg,

      appBar: AppBar(
        backgroundColor: AppColors.kBlue,
        foregroundColor: Colors.white,
        title: const Text('About Me'),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Icon(
                Icons.flutter_dash,
                size: 75,
                color: AppColors.kBlue,
              ),
            ),

            const SizedBox(height: 20),

            const Center(
              child: Text(
                'Mobile App Developer',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.kDark,
                ),
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Who Am I?',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.kBlue,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'I am a Computer Science student specializing in '
                  'Information Systems, with a strong interest in mobile '
                  'application development using Flutter. I enjoy turning '
                  'ideas into modern, user-friendly mobile applications.',
              style: TextStyle(
                fontSize: 16,
                color: AppColors.kDark,
                height: 1.6,
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'What I Do',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.kBlue,
              ),
            ),

            const SizedBox(height: 12),

            _buildSkill(
              Icons.phone_android,
              'Flutter App Development',
            ),

            _buildSkill(
              Icons.code,
              'Dart Programming',
            ),

            _buildSkill(
              Icons.api,
              'REST API Integration',
            ),

            _buildSkill(
              Icons.storage,
              'Firebase & Backend Basics',
            ),

            _buildSkill(
              Icons.design_services,
              'UI/UX Implementation',
            ),

            _buildSkill(
              Icons.architecture,
              'Clean Code & Architecture',
            ),

            const SizedBox(height: 25),

            const Text(
              'My Goal',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.kBlue,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'My goal is to keep learning and improving my skills, '
                  'build high-quality mobile applications, and create '
                  'smooth digital experiences that solve real-world problems.',
              style: TextStyle(
                fontSize: 16,
                color: AppColors.kDark,
                height: 1.6,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSkill(IconData icon, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(
            icon,
            color: AppColors.kBlue,
            size: 22,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                color: AppColors.kDark,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
