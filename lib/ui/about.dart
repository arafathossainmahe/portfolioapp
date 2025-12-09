import 'package:flutter/material.dart';

class Feature {
  final IconData icon;
  final String title;
  final String description;

  Feature({required this.icon, required this.title, required this.description});
}

class AboutSection extends StatelessWidget {
  AboutSection({super.key});

  final List<Feature> features = [
    Feature(
      icon: Icons.code, // Code2
      title: "Clean Code",
      description:
          "Writing maintainable, scalable code that stands the test of time",
    ),
    Feature(
      icon: Icons.palette_outlined, // Palette
      title: "Creative Design",
      description:
          "Transforming ideas into beautiful, user-friendly interfaces",
    ),
    Feature(
      icon: Icons.rocket_launch, // Rocket
      title: "Fast Performance",
      description:
          "Optimizing every detail for lightning-fast user experiences",
    ),
    Feature(
      icon: Icons.people_alt_outlined, // Users
      title: "Collaboration",
      description: "Working seamlessly with teams to bring visions to life",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    // Mimics the 'bg-white' and 'py-20' with a white background and vertical padding
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 80.0),
      child: Center(
        child: Container(
          // Mimics 'max-w-6xl mx-auto'
          constraints: const BoxConstraints(maxWidth: 1200),
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              // --- Header Section (text-center mb-16) ---
              const Padding(
                padding: EdgeInsets.only(bottom: 64.0),
                child: Column(
                  children: [
                    Text(
                      "About Me",
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    // Mimics the gradient divider 'w-20 h-1 bg-gradient-to-r from-purple-500 to-pink-500'
                    _GradientDivider(),
                  ],
                ),
              ),

              // --- Main Content (grid md:grid-cols-2 gap-12 items-center mb-16) ---
              Padding(
                padding: const EdgeInsets.only(bottom: 64.0),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    // Check if screen is large enough for a 2-column layout (similar to md:)
                    bool isLargeScreen = constraints.maxWidth > 768;

                    return isLargeScreen
                        ? Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Text Column
                              const Expanded(child: _AboutText()),
                              const SizedBox(width: 48),
                              // Image Column
                              Expanded(child: _AboutImage()),
                            ],
                          )
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Text Column
                              const _AboutText(),
                              const SizedBox(height: 48),
                              // Image Column
                              _AboutImage(),
                            ],
                          );
                  },
                ),
              ),

              // --- Features Grid (grid sm:grid-cols-2 lg:grid-cols-4 gap-6) ---
              // Using GridView for responsive layout (simulating sm:2, lg:4 columns)
              LayoutBuilder(
                builder: (context, constraints) {
                  int crossAxisCount = 1; // Default for small screens
                  if (constraints.maxWidth > 1024) {
                    crossAxisCount = 4; // lg:grid-cols-4
                  } else if (constraints.maxWidth > 640) {
                    crossAxisCount = 2; // sm:grid-cols-2
                  }

                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: features.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: 24.0, // gap-6
                      mainAxisSpacing: 24.0, // gap-6
                      childAspectRatio: 1.2, // Adjust as needed
                    ),
                    itemBuilder: (context, index) {
                      return FeatureCard(feature: features[index]);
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

// --- Helper Widgets ---

// Mimics 'w-20 h-1 bg-gradient-to-r from-purple-500 to-pink-500 mx-auto'
class _GradientDivider extends StatelessWidget {
  const _GradientDivider();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      height: 4,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF9333ea), // purple-600 (approx)
            Color(0xFFec4899), // pink-500
          ],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
    );
  }
}

// Mimics the textual content
class _AboutText extends StatelessWidget {
  const _AboutText();

  @override
  Widget build(BuildContext context) {
    const TextStyle textStyle = TextStyle(
      fontSize: 16,
      color: Colors.black54, // text-gray-600
      height: 1.5,
    );

    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(bottom: 16.0), // mb-4
          child: Text(
            "I'm a passionate developer with a love for creating exceptional digital experiences. "
            "With over 2 years of experience in Mobile Application Developer, I specialize in building modern, "
            "responsive applications that users love.",
            style: textStyle,
          ),
        ),
        Padding(
          padding: EdgeInsets.only(bottom: 16.0), // mb-4
          child: Text(
            "My journey in tech started with a curiosity about how things work, and has evolved "
            "into a career where I get to solve complex problems and build solutions that make "
            "a real impact.",
            style: textStyle,
          ),
        ),
        Text(
          "When I'm not coding, you'll find me exploring new technologies, contributing to "
          "open source, or sharing knowledge with the developer community.",
          style: textStyle,
        ),
      ],
    );
  }
}

// Mimics the image section
class _AboutImage extends StatelessWidget {
  // Original Image URL
  static const String imageUrl =
      "https://images.unsplash.com/photo-1519217651866-847339e674d4?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxjcmVhdGl2ZSUyMHdvcmtzcGFjZXxlbnwxfHx8fDE3NjM4ODIyMDZ8MA&ixlib=rb-4.1.0&q=80&w=1080&utm_source=figma&utm_medium=referral";

  @override
  Widget build(BuildContext context) {
    // Mimics the aspect-square, rounded-2xl overflow-hidden bg-gradient-to-br... p-1
    return AspectRatio(
      aspectRatio: 1.0,
      child: Container(
        padding: const EdgeInsets.all(4.0), // p-1 (approx)
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.0), // rounded-2xl
          gradient: const LinearGradient(
            colors: [
              Color(0xFFa855f7), // purple-500
              Color(0xFFec4899), // pink-500
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12.0), // rounded-xl
          child: Image.network(
            imageUrl,
            fit: BoxFit.cover,
            // Placeholder/error handling is recommended in production code
          ),
        ),
      ),
    );
  }
}

// Stateful Widget to handle the hover effects on the Feature Cards
class FeatureCard extends StatefulWidget {
  final Feature feature;

  const FeatureCard({super.key, required this.feature});

  @override
  State<FeatureCard> createState() => _FeatureCardState();
}

class _FeatureCardState extends State<FeatureCard> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    // MouseRegion for detecting hover events
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() => _isHovering = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        // transition-all duration-300
        padding: const EdgeInsets.all(24.0),
        // p-6
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.0),
          // rounded-xl
          // Mimics hover:shadow-lg
          boxShadow: _isHovering
              ? [
                  BoxShadow(
                    color: Colors.grey.withValues(alpha: 0.5),
                    spreadRadius: 2,
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
          // Mimics bg-gray-50 and hover:bg-gradient-to-br hover:from-purple-50 hover:to-pink-50
          gradient: _isHovering
              ? const LinearGradient(
                  colors: [
                    Color(0xFFf5f3ff), // purple-50
                    Color(0xFFfdf2f8), // pink-50
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : const LinearGradient(
                  colors: [Color(0xFFf9fafb), Color(0xFFf9fafb)], // gray-50
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon Container
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: 48,
              // w-12
              height: 48,
              // h-12
              margin: const EdgeInsets.only(bottom: 16.0),
              // mb-4
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.0), // rounded-lg
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFFa855f7), // purple-500
                    Color(0xFFec4899), // pink-500
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              // Mimics group-hover:scale-110
              transform: Matrix4.identity()..scale(_isHovering ? 1.1 : 1.0),
              alignment: Alignment.center,
              child: Icon(
                widget.feature.icon,
                size: 24, // w-6 h-6
                color: Colors.white, // text-white
              ),
            ),
            // Title
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0), // mb-2
              child: Text(
                widget.feature.title,
                style: const TextStyle(
                  fontSize: 18, // h3 (approx)
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            // Description
            Text(
              widget.feature.description,
              style: const TextStyle(
                fontSize: 12, // text-sm
                color: Colors.black54, // text-gray-600
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

// --- Example Usage ---
/*
// To use this in your main app, you would wrap it in a Scaffold:
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(
        body: SingleChildScrollView(
          child: AboutSection(),
        ),
      ),
    );
  }
}
*/
