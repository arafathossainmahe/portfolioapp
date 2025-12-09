import 'package:flutter/material.dart';

// 1. GlobalKey for the target section (simulating 'projects' ID)
final GlobalKey projectsKey = GlobalKey();

// --- Data Models (for Skills Section) ---
class Skill {
  final String name;
  final int level;

  const Skill({required this.name, required this.level});
}

class SkillCategory {
  final String category;
  final List<Skill> skills;

  const SkillCategory({required this.category, required this.skills});
}
// --- End Data Models ---

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Portfolio Hero',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Inter', // Assuming Inter font is available or substitute
        brightness: Brightness.dark,
        primarySwatch: Colors.purple,
      ),
      home: const MainPortfolioScreen(),
    );
  }
}

class MainPortfolioScreen extends StatelessWidget {
  const MainPortfolioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // ScrollController is needed to manage scrolling to a specific key
    final ScrollController scrollController = ScrollController();

    // Function to scroll to the Projects section
    void scrollToProjects() {
      final context = projectsKey.currentContext;
      if (context != null) {
        Scrollable.ensureVisible(
          context,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
          alignment: 0.0,
        );
      }
    }

    return Scaffold(
      body: SingleChildScrollView(
        controller: scrollController,
        child: Column(
          children: [
            // The main Hero Section
            HeroSection(scrollToProjects: scrollToProjects),

            // 7. Integrated Skills Section
            const SkillsSection(),

            // 2. Simulated Projects Section (the scroll target)
            Container(
              key: projectsKey,
              color: const Color(0xFF1E293B), // Tailwind slate-800/900
              height: 500,
              alignment: Alignment.center,
              child: const Text(
                'Projects Section Start (Scroll Target)',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white70,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 3. Hero Section Widget
class HeroSection extends StatelessWidget {
  final VoidCallback scrollToProjects;

  const HeroSection({super.key, required this.scrollToProjects});

  @override
  Widget build(BuildContext context) {
    // Get screen height to implement min-h-screen
    final screenHeight = MediaQuery.of(context).size.height;

    return Container(
      height: screenHeight,
      // Tailwind: bg-gradient-to-br from-slate-900 via-purple-900 to-slate-900
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF0F172A), // slate-900
            Color(0xFF5B21B6), // purple-900
            Color(0xFF0F172A), // slate-900
          ],
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background Image (Absolute inset-0, opacity-10)
          Positioned.fill(
            child: Opacity(
              opacity: 0.10,
              child: Image.network(
                // Placeholder image from the original URL
                'https://images.unsplash.com/photo-1666723043169-22e29545675c?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxwcm9mZXNzaW9uYWwlMjB3b3Jrc3BhY2UlMjBkZXNrfGVufDF8fHx8MTc2Mzg1ODQwNXww&ixlib=rb-4.1.0&q=80&w=1080&utm_source=figma&utm_medium=referral',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    Container(color: Colors.black12), // Fallback
              ),
            ),
          ),

          // Main Content (container mx-auto px-4)
          Center(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                constraints: const BoxConstraints(
                    maxWidth: 768), // max-w-4xl (approx. in Tailwind)
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Tag: Available for work
                    Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.purple.withValues(alpha: 0.2), // purple-500/20
                        borderRadius: BorderRadius.circular(999), // rounded-full
                        border: Border.all(
                            color: Colors.purple.shade500.withValues(alpha: 0.3)),
                      ),
                      child: Text(
                        'Available for work',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.purple.shade200, // purple-200
                        ),
                      ),
                    ),

                    // Title: Hi, I'm Your Name
                    Padding(
                      padding: const EdgeInsets.only(bottom: 24.0),
                      child: Text.rich(
                        TextSpan(
                          text: "Hi, I'm ",
                          style: TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                            height: 1.2,
                          ),
                          children: [
                            TextSpan(
                              text: 'Your Name',
                              // Complex: text-transparent bg-clip-text bg-gradient-to-r from-purple-400 to-pink-400
                              style: TextStyle(
                                foreground: Paint()
                                  ..shader = const LinearGradient(
                                    colors: <Color>[
                                      Color(0xFFC084FC), // purple-400
                                      Color(0xFFF472B6), // pink-400
                                    ],
                                  ).createShader(
                                      const Rect.fromLTWH(0.0, 0.0, 200.0, 70.0)),
                              ),
                            ),
                          ],
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),

                    // Subtitle: Full Stack Developer...
                    Padding(
                      padding: const EdgeInsets.only(bottom: 24.0),
                      child: Text(
                        'Full Stack Developer & UI/UX Designer',
                        style: TextStyle(
                          fontSize: 24,
                          color: Colors.grey.shade300, // gray-300
                          fontWeight: FontWeight.w300,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),

                    // Paragraph
                    Padding(
                      padding: const EdgeInsets.only(bottom: 32.0),
                      child: Container(
                        constraints:
                        const BoxConstraints(maxWidth: 512), // max-w-2xl
                        child: Text(
                          'I craft beautiful digital experiences with clean code and thoughtful design. Specializing in modern web applications that make a difference.',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey.shade400, // gray-400
                            height: 1.5,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),

                    // Buttons
                    Wrap(
                      spacing: 16.0,
                      runSpacing: 16.0,
                      alignment: WrapAlignment.center,
                      children: [
                        // Button 1: View My Work
                        GradientButton(
                          text: 'View My Work',
                          onPressed: scrollToProjects,
                        ),
                        // Button 2: Get in Touch
                        OutlineButton(
                          text: 'Get in Touch',
                          onPressed: () {
                            // Implement navigation to contact section or a dialog
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Navigating to Contact Section'),
                                duration: Duration(seconds: 1),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Bouncing Scroll Down Arrow
          Positioned(
            bottom: 32, // absolute bottom-8
            child: BouncingArrow(scrollToProjects: scrollToProjects),
          ),
        ],
      ),
    );
  }
}

// 4. Custom Widget for the primary gradient button
class GradientButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;

  const GradientButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  State<GradientButton> createState() => _GradientButtonState();
}

class _GradientButtonState extends State<GradientButton> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (event) => setState(() => _isHovering = true),
      onExit: (event) => setState(() => _isHovering = false),
      child: GestureDetector(
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          // Tailwind: hover:-translate-y-0.5
          transform: _isHovering
              ? Matrix4.translationValues(0, -4.0, 0)
              : Matrix4.identity(),
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
          // Tailwind: px-8 py-3
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.0), // rounded-lg
            // Tailwind: bg-gradient-to-r from-purple-500 to-pink-500
            gradient: const LinearGradient(
              colors: [
                Color(0xFF8B5CF6), // purple-500
                Color(0xFFEC4899), // pink-500
              ],
            ),
            // Tailwind: hover:shadow-lg hover:shadow-purple-500/50
            boxShadow: _isHovering
                ? [
              BoxShadow(
                color: const Color(0xFF8B5CF6).withValues(alpha: 0.5),
                blurRadius: 15,
                offset: const Offset(0, 5),
              ),
            ]
                : [],
          ),
          child: Text(
            widget.text,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}

// 5. Custom Widget for the secondary outline button
class OutlineButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const OutlineButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.0), // rounded-lg
      ),
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          // Tailwind: px-8 py-3
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
          foregroundColor: Colors.white,
          side: BorderSide(
            // Tailwind: border border-purple-500/50
            color: const Color(0xFF8B5CF6).withValues(alpha: 0.5),
          ),
          // Tailwind: hover:bg-purple-500/10
          backgroundColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
          ),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}

// 6. Bouncing Arrow Widget (Stateful for Animation)
class BouncingArrow extends StatefulWidget {
  final VoidCallback scrollToProjects;
  const BouncingArrow({super.key, required this.scrollToProjects});

  @override
  State<BouncingArrow> createState() => _BouncingArrowState();
}

class _BouncingArrowState extends State<BouncingArrow>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    // Setup AnimationController for animate-bounce
    _controller = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    )..repeat(reverse: true); // repeats and reverses the animation

    // Tween to move the arrow down and back up (0.0 to 1.0)
    _animation = Tween<double>(begin: 0.0, end: 15.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOutSine, // Smooth bounce
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _animation.value), // Apply bounce offset
          child: IconButton(
            onPressed: widget.scrollToProjects,
            icon: const Icon(
              Icons.arrow_downward, // Equivalent to Lucide's ArrowDown
              size: 24, // w-6 h-6
              color: Color(0xFFC084FC), // purple-400
            ),
            tooltip: 'Scroll down to projects',
          ),
        );
      },
    );
  }
}

// 8. Skills Section (Adapted for Dark Theme)
class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  final List<SkillCategory> skillCategories = const [
    SkillCategory(
      category: "Frontend",
      skills: [
        Skill(name: "Flutter", level: 90), // Increased level for better demo
        Skill(name: "Dart", level: 85),
        Skill(name: "C++", level: 50),
        Skill(name: "Kotlin", level: 50)


      ],
    ),
    SkillCategory(
      category: "Backend & Data",
      skills: [
        Skill(name: "Rest API", level: 60),
        Skill(name: "Firebase/Firestore", level: 75),
      ],
    ),
    SkillCategory(
      category: "Tools & Design",
      skills: [
        Skill(name: "Git & CI/CD", level: 80),
        Skill(name: "Figma", level: 70),
        Skill(name: "TypeScript", level: 65),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      // Dark Theme Adaptation: Using slate-900 to match Hero background
      color: const Color(0xFF0F172A),
      padding: const EdgeInsets.symmetric(vertical: 80.0), // py-20
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1200), // max-w-6xl
          padding: const EdgeInsets.symmetric(horizontal: 16.0), // px-4
          child: Column(
            children: [
              // Header
              const _SectionHeader(),
              const SizedBox(height: 64), // mb-16 (approx)

              // Responsive Grid
              LayoutBuilder(
                builder: (context, constraints) {
                  int crossAxisCount = 1;
                  // Adjusting aspect ratio to fit content comfortably on different sizes
                  double childAspectRatio = 1.0;

                  if (constraints.maxWidth > 1024) {
                    crossAxisCount = 3; // lg:grid-cols-3
                    childAspectRatio = 0.8;
                  } else if (constraints.maxWidth > 768) {
                    crossAxisCount = 2; // md:grid-cols-2
                    childAspectRatio = 0.9;
                  } else if (constraints.maxWidth > 480) {
                    // Slight adjustment for better mobile/small tablet view
                    childAspectRatio = 1.1;
                  }

                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: skillCategories.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: 32.0, // gap-8
                      mainAxisSpacing: 32.0,
                      childAspectRatio: childAspectRatio,
                    ),
                    itemBuilder: (context, index) {
                      return SkillCategoryCard(category: skillCategories[index]);
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}


class _SectionHeader extends StatelessWidget {
  const _SectionHeader();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          "Skills & Expertise",
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.white, // Dark Theme Adaptation
          ),
        ),
        const SizedBox(height: 16), // mb-4
        // Gradient Divider
        Container(
          width: 80,
          height: 4,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFa855f7), Color(0xFFec4899)], // from-purple-500 to-pink-500
            ),
          ),
        ),
      ],
    );
  }
}

// Interactive Skill Card
class SkillCategoryCard extends StatefulWidget {
  final SkillCategory category;

  const SkillCategoryCard({super.key, required this.category});

  @override
  State<SkillCategoryCard> createState() => _SkillCategoryCardState();
}

class _SkillCategoryCardState extends State<SkillCategoryCard> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() => _isHovering = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(24.0), // p-6
        decoration: BoxDecoration(
          // Dark Theme Adaptation: Slate-800 for card background
            color: const Color(0xFF1E293B), // bg-slate-800
            borderRadius: BorderRadius.circular(12.0), // rounded-xl
            // hover:shadow-lg transition-shadow
            boxShadow: _isHovering
                ? [
              BoxShadow(
                color: Colors.purple.withValues(alpha: 0.3), // Purple-toned shadow
                blurRadius: 20,
                offset: const Offset(0, 5),
              )
            ]
                : [],
            border: Border.all(
              color: _isHovering
                  ? const Color(0xFFa855f7).withValues(alpha: 0.5)
                  : Colors.transparent, // Subtle border on hover
              width: 1.0,
            )
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min, // Allow card to wrap content vertically
          children: [
            // Category Title (Gradient Text)
            Padding(
              padding: const EdgeInsets.only(bottom: 24.0), // mb-6
              child: ShaderMask(
                shaderCallback: (bounds) => const LinearGradient(
                  colors: [Color(0xFF9333ea), Color(0xFFdb2777)], // purple-600 to pink-600
                ).createShader(bounds),
                child: Text(
                  widget.category.category,
                  style: const TextStyle(
                    fontSize: 24, // h3 size approx
                    fontWeight: FontWeight.bold,
                    color: Colors.white, // Necessary for ShaderMask
                  ),
                ),
              ),
            ),

            // Skills List
            Column(
              children: widget.category.skills
                  .map((skill) => Padding(
                padding: const EdgeInsets.only(bottom: 16.0), // space-y-4
                child: _SkillBar(skill: skill),
              ))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}

// Individual Skill Progress Bar
class _SkillBar extends StatelessWidget {
  final Skill skill;

  const _SkillBar({required this.skill});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Label Row
        Padding(
          padding: const EdgeInsets.only(bottom: 8.0), // mb-2
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                skill.name,
                style: const TextStyle(
                  fontSize: 14, // text-sm
                  color: Colors.white70, // Dark Theme Adaptation
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                "${skill.level}%",
                style: TextStyle(
                  fontSize: 14, // text-sm
                  color: Colors.grey.shade400, // text-gray-400
                ),
              ),
            ],
          ),
        ),

        // Progress Bar Track
        Container(
          height: 8, // h-2
          width: double.infinity,
          decoration: BoxDecoration(
            // Dark Theme Adaptation: Slate-700 for track background
            color: const Color(0xFF334155), // bg-slate-700
            borderRadius: BorderRadius.circular(999), // rounded-full
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Stack(
                children: [
                  // Gradient Fill
                  // Note: In a real app, you might want to animate this width on load
                  Container(
                    width: constraints.maxWidth * (skill.level / 100),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFa855f7), Color(0xFFec4899)], // purple-500 to pink-500
                      ),
                      borderRadius: BorderRadius.circular(999), // rounded-full
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}