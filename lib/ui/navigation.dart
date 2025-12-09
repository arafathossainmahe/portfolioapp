import 'dart:ui'; // Required for ImageFilter
import 'package:flutter/material.dart';

// --- Data Models ---
class NavItem {
  final String label;
  final String href;

  const NavItem({required this.label, required this.href});
}

class NavigationBar1 extends StatefulWidget {
  const NavigationBar1({super.key});

  @override
  State<NavigationBar1> createState() => _NavigationBarState();
}

class _NavigationBarState extends State<NavigationBar1> {
  bool _isOpen = false;

  final List<NavItem> _navItems = const [
    NavItem(label: "About", href: "#about"),
    NavItem(label: "Projects", href: "#projects"),
    NavItem(label: "Skills", href: "#skills"),
    NavItem(label: "Contact", href: "#contact"),
  ];

  void _handleNavClick(String href) {
    setState(() {
      _isOpen = false;
    });
    // Simulate smooth scrolling
    debugPrint("Navigating to $href with smooth scroll...");
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 768;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Main Navigation Bar
        // Use ClipRect to contain the backdrop blur within this widget
        ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
            // backdrop-blur-md
            child: Container(
              height: 64, // h-16
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.8), // bg-white/80
                border: const Border(
                  bottom: BorderSide(
                    color: Color(0xFFe5e7eb), // border-gray-200
                    width: 1.0,
                  ),
                ),
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 0,
              ),
              child: Center(
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 1200),
                  // container mx-auto
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Logo / Title
                      _GradientLogo(),

                      // Desktop Navigation
                      if (isDesktop)
                        Row(
                          children: _navItems.map((item) {
                            return Padding(
                              padding: const EdgeInsets.only(left: 32.0),
                              // gap-8
                              child: _DesktopNavLink(
                                item: item,
                                onTap: () => _handleNavClick(item.href),
                              ),
                            );
                          }).toList(),
                        ),

                      // Mobile Menu Button
                      if (!isDesktop)
                        IconButton(
                          onPressed: () => setState(() => _isOpen = !_isOpen),
                          icon: Icon(
                            _isOpen ? Icons.close : Icons.menu,
                            color: const Color(0xFF374151), // text-gray-700
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),

        // Mobile Dropdown Menu
        if (_isOpen && !isDesktop)
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(
                bottom: BorderSide(color: Color(0xFFe5e7eb)), // border-gray-200
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 16.0,
                horizontal: 16.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: _navItems.map((item) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    // space-y-2 logic
                    child: _MobileNavLink(
                      item: item,
                      onTap: () => _handleNavClick(item.href),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
      ],
    );
  }
}

// --- Helper Widgets ---

// 1. Gradient Logo Text
class _GradientLogo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (bounds) => const LinearGradient(
        colors: [
          Color(0xFF9333ea),
          Color(0xFFdb2777),
        ], // purple-600 to pink-600
      ).createShader(bounds),
      child: const Text(
        "Portfolio",
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white, // Required for ShaderMask to work on text
        ),
      ),
    );
  }
}

// 2. Desktop Navigation Link (with Hover Gradient)
class _DesktopNavLink extends StatefulWidget {
  final NavItem item;
  final VoidCallback onTap;

  const _DesktopNavLink({required this.item, required this.onTap});

  @override
  State<_DesktopNavLink> createState() => _DesktopNavLinkState();
}

class _DesktopNavLinkState extends State<_DesktopNavLink> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() => _isHovering = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: _isHovering
            ? ShaderMask(
                shaderCallback: (bounds) => const LinearGradient(
                  colors: [
                    Color(0xFF9333ea),
                    Color(0xFFdb2777),
                  ], // purple-600 to pink-600
                ).createShader(bounds),
                child: Text(
                  widget.item.label,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.white, // Masked
                  ),
                ),
              )
            : Text(
                widget.item.label,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF374151), // text-gray-700
                ),
              ),
      ),
    );
  }
}

// 3. Mobile Navigation Link
class _MobileNavLink extends StatefulWidget {
  final NavItem item;
  final VoidCallback onTap;

  const _MobileNavLink({required this.item, required this.onTap});

  @override
  State<_MobileNavLink> createState() => _MobileNavLinkState();
}

class _MobileNavLinkState extends State<_MobileNavLink> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onTap,
      onHover: (val) => setState(() => _isHovering = val),
      borderRadius: BorderRadius.circular(8.0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.0),
          gradient: _isHovering
              ? const LinearGradient(
                  colors: [Color(0xFFf5f3ff), Color(0xFFfdf2f8)],
                  // purple-50 to pink-50
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                )
              : null,
        ),
        child: Text(
          widget.item.label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Color(0xFF374151), // text-gray-700
          ),
        ),
      ),
    );
  }
}
