import 'package:flutter/material.dart';
import 'package:portfolioapp/ui/about.dart';
import 'package:portfolioapp/ui/contact.dart';
import 'package:portfolioapp/ui/hero.dart';
import 'package:portfolioapp/ui/navigation.dart';
import 'package:portfolioapp/ui/projectsection.dart';
import 'package:portfolioapp/ui/skill.dart' hide HeroSection;

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _projectsKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();
  final List<String> skills = const ['ইন্টারমিডিয়েট লেভেলের ফ্লাটার ডেভেলপার', 'REST API ইন্টিগ্রেশন (HTTP/Dio)', 'গুগল ফায়ারবেস (Authentication, Firestore)', 'UI/UX ডিজাইনিং (Sleek and Simple)'];

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: NavigationBar1()),
      body: SingleChildScrollView(
        controller: _scrollController,
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            HeroSection(scrollController: _scrollController, projectsKey: _projectsKey, contactKey: _contactKey),
            AboutSection(),
            Container(key: _projectsKey, child: ProjectsSection()),
            SkillsSection(),
            Container(key: _contactKey, child: ContactSection()),
          ],
        ),
      ),
    );
  }
}
