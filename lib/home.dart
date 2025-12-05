import 'package:flutter/material.dart';
import 'package:portfolioapp/ui/about.dart';
import 'package:portfolioapp/ui/contact.dart';
import 'package:portfolioapp/ui/hero.dart';
import 'package:portfolioapp/ui/navigation.dart';
import 'package:portfolioapp/ui/projectsection.dart';
import 'package:portfolioapp/ui/skill.dart' hide HeroSection;

class Home extends StatelessWidget {
  const Home({super.key});

  final List<String> skills = const [
    'ইন্টারমিডিয়েট লেভেলের ফ্লাটার ডেভেলপার',
    'REST API ইন্টিগ্রেশন (HTTP/Dio)',
    'গুগল ফায়ারবেস (Authentication, Firestore)',
    'UI/UX ডিজাইনিং (Sleek and Simple)',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: NavigationBar1()),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(child: HeroSection()),
            Container(child: AboutSection()),
            Container(child: ProjectsSection()),
            Container(child: SkillsSection()),
            Container(child: ContactSection()),
          ],
        ),
      ),
    );
    ;
  }
}
