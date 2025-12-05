import 'package:flutter/material.dart';

// Mapping Lucide ArrowDown to Material Icon
const IconData arrowDownIcon = Icons.keyboard_arrow_down_rounded;

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  // Utility method to simulate scrolling
  void _scrollToProjects(BuildContext context) {
    debugPrint("Simulating scroll to 'projects' section...");
    // In a real app, this would use a ScrollController or GlobalKey
  }

  // --- Responsive Sizing Helper ---
  // Calculates font size based on screen width (Mobile-first approach)
  double _getResponsiveTitleSize(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width > 1024) { // Desktop
      return 64.0;
    } else if (width > 600) { // Tablet
      return 56.0;
    } else { // Mobile
      return 48.0;
    }
  }

  double _getResponsiveSubtitleSize(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width > 1024) {
      return 28.0;
    } else if (width > 600) {
      return 24.0;
    } else {
      return 20.0;
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    // Use full screen height on mobile/tablet, slightly less on huge desktops.
    final heroHeight = screenWidth > 1200 ? screenHeight * 1 : screenHeight;

    // Gradient Background Colors
    const Color slate900 = Color(0xFF0f172a);
    const Color purple900 = Color(0xFF581c87);

    return Container(
      // Set adaptive height
      height: heroHeight,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [slate900, purple900, slate900],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // 1. Absolute background image overlay (bg-cover bg-center opacity-10)
          Positioned.fill(
            child: Opacity(
              opacity: 0.1,
              child: Image.network(
                // Placeholder image URL for professional workspace desk
                'https://placehold.co/1080x1920/1e293b/ffffff/png?text=Workspace+Background',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    Container(color: slate900),
              ),
            ),
          ),

          // 2. Content Container (container mx-auto px-4 relative z-10)
          Center(
            child: Padding(
              // Adaptive horizontal padding for the content container
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth > 600 ? 32.0 : 16.0,
              ),
              child: Container(
                constraints: const BoxConstraints(maxWidth: 960), // max-w-5xl
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Tag: "Available for work"
                    Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFa855f7).withOpacity(0.2),
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(
                          color: const Color(0xFFa855f7).withOpacity(0.3),
                        ),
                      ),
                      child: const Text(
                        "Available for work",
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFFe9d5ff), // purple-200
                        ),
                      ),
                    ),

                    // Main Heading: Hi, I'm Your Name (Responsive Font Size)
                    Padding(
                      padding: EdgeInsets.only(bottom: 24.0, top: screenWidth > 600 ? 0.0 : 8.0), // Adjust top margin for mobile
                      child: RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          style: TextStyle(
                            fontSize: _getResponsiveTitleSize(context), // Responsive Size
                            fontWeight: FontWeight.w800,
                            height: 1.1,
                            color: Colors.white,
                          ),
                          children: [
                            const TextSpan(text: "Hi, I'm "),
                            WidgetSpan(
                              child: ShaderMask(
                                shaderCallback: (bounds) =>
                                    const LinearGradient(
                                      colors: [
                                        Color(0xFFc084fc),
                                        Color(0xFFf472b6),
                                      ],
                                    ).createShader(bounds),
                                child: Text(
                                  "Hossain Arafat",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: _getResponsiveTitleSize(context),
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Subheading: Mobile Application Developer (Responsive Font Size)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 24.0),
                      child: Text(
                        "Mobile Application Developer",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: _getResponsiveSubtitleSize(context), // Responsive Size
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFFd1d5db), // gray-300
                        ),
                      ),
                    ),

                    // Description
                    const Padding(
                      padding: EdgeInsets.only(bottom: 32.0),
                      child: Text(
                        "I craft beautiful digital experiences with clean code and thoughtful design. "
                            "Specializing in modern mobile application that make a difference.",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          color: Color(0xFF9ca3af), // gray-400
                        ),
                      ),
                    ),

                    // Buttons (flex gap-4 justify-center flex-wrap) - Wrap widget handles responsiveness well
                    Wrap(
                      spacing: 16.0,
                      runSpacing: 16.0,
                      alignment: WrapAlignment.center,
                      children: [
                        _GradientButton(
                          label: "View My Work",
                          onPressed: () => _scrollToProjects(context),
                        ),
                        _BorderedButton(
                          label: "Get in Touch",
                          href: "#contact",
                          onPressed: () {
                            debugPrint("Navigating to Contact Section...");
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          // 3. Bouncing Scroll Down Arrow (absolute bottom-8 animate-bounce)
          Positioned(
            bottom: 32,
            child: GestureDetector(
              onTap: () => _scrollToProjects(context),
              child: const _BouncingArrow(),
            ),
          ),
        ],
      ),
    );
  }
}

// --- Helper Widgets (No changes needed, they scale with their parent) ---

// Gradient Button (View My Work)
class _GradientButton extends StatefulWidget {
  final String label;
  final VoidCallback onPressed;

  const _GradientButton({required this.label, required this.onPressed});

  @override
  State<_GradientButton> createState() => __GradientButtonState();
}

class __GradientButtonState extends State<_GradientButton> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() => _isHovering = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        // Mimics hover:-translate-y-0.5
        transform: Matrix4.translationValues(0, _isHovering ? -2 : 0, 0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.0), // rounded-lg
          gradient: const LinearGradient(
            colors: [Color(0xFFa855f7), Color(0xFFec4899)],
            // from-purple-500 to-pink-500
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          // Mimics hover:shadow-lg hover:shadow-purple-500/50
          boxShadow: _isHovering
              ? [
            BoxShadow(
              color: const Color(0xFFa855f7).withOpacity(0.5),
              blurRadius: 10,
              spreadRadius: 2,
            ),
          ]
              : null,
        ),
        child: MaterialButton(
          onPressed: widget.onPressed,
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
          // px-8 py-3
          color: Colors.transparent,
          elevation: 0,
          hoverElevation: 0,
          splashColor: Colors.white.withOpacity(0.2),
          child: Text(
            widget.label,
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

// Bordered Button (Get in Touch)
class _BorderedButton extends StatefulWidget {
  final String label;
  final String href;
  final VoidCallback onPressed;

  const _BorderedButton({
    required this.label,
    required this.href,
    required this.onPressed,
  });

  @override
  State<_BorderedButton> createState() => __BorderedButtonState();
}

class __BorderedButtonState extends State<_BorderedButton> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    // hover:bg-purple-500/10 transition-all duration-300
    final hoverColor = const Color(0xFFa855f7).withOpacity(0.1);

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() => _isHovering = false),
      child: MaterialButton(
        onPressed: widget.onPressed,
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
        // px-8 py-3
        color: _isHovering ? hoverColor : Colors.transparent,
        elevation: 0,
        hoverElevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0), // rounded-lg
          side: BorderSide(
            color: const Color(0xFFa855f7).withOpacity(0.5),
            // border border-purple-500/50
            width: 1.0,
          ),
        ),
        child: Text(
          widget.label,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}

// Bouncing Arrow (Scroll Down) - Refactored for continuous animation
class _BouncingArrow extends StatefulWidget {
  const _BouncingArrow();

  @override
  State<_BouncingArrow> createState() => __BouncingArrowState();
}

class __BouncingArrowState extends State<_BouncingArrow>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1), // One full bounce cycle
    )..repeat(reverse: true); // Repeat indefinitely, reversing direction

    // Animate from (0, 0) to (0, -10) which represents the bounce up
    _animation = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(0, -10),
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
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
    // Use an AnimatedBuilder to rebuild only the icon/transform when the animation changes
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.translate(
          offset: _animation.value,
          child: Icon(
            arrowDownIcon, // ArrowDown icon
            size: 36, // Slightly bigger for better visibility/target
            color: const Color(0xFFc084fc), // text-purple-400
          ),
        );
      },
    );
  }
}