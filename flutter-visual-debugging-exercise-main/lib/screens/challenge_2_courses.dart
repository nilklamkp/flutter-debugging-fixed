import 'package:flutter/material.dart';

// LEVEL 2 — COURSE CARDS
// There is no missing source code: improve the visible layout with widgets.
class Challenge2CoursesApp extends StatelessWidget {
  const Challenge2CoursesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: const Text('My Courses'),
          centerTitle: true,
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Enrolled Courses',
                  style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87)),
              const SizedBox(height: 20),
              const Row(
                children: [
                  Expanded(
                      child: CourseCard(
                          icon: Icons.computer,
                          title: 'Mobile App',
                          code: 'CS201')),
                  SizedBox(width: 12),
                  Expanded(
                      child: CourseCard(
                          icon: Icons.calculate,
                          title: 'Data Science',
                          code: 'CS202')),
                  SizedBox(width: 12),
                  Expanded(
                      child: CourseCard(
                          icon: Icons.cloud, title: 'Cloud', code: 'CS203')),
                ],
              ),
              const SizedBox(height: 20),
              const Text('Total Courses: 3',
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87)),
              const SizedBox(height: 16),
              Center(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('View All Courses'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CourseCard extends StatelessWidget {
  const CourseCard(
      {super.key,
      required this.icon,
      required this.title,
      required this.code});

  final IconData icon;
  final String title;
  final String code;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 140,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.indigo.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(icon, size: 32, color: Colors.indigo),
          const SizedBox(height: 8),
          Text(title,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(code, style: const TextStyle(fontSize: 12, color: Colors.black54)),
        ],
      ),
    );
  }
}
