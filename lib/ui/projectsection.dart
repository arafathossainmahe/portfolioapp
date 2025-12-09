import 'package:flutter/material.dart';

// --- Data Model ---
class Project {
  final String title;
  final String description;
  final String image;
  final List<String> tags;
  final String github;
  final String live;

  const Project({
    required this.title,
    required this.description,
    required this.image,
    required this.tags,
    required this.github,
    required this.live,
  });
}

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  final List<Project> projects = const [
    Project(
      title: "E-Commerce Platform",
      description:
          "A full-stack e-commerce solution with real-time inventory management and payment processing",
      image:
          "https://images.unsplash.com/photo-1643116774075-acc00caa9a7b?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHx3ZWIlMjBkZXZlbG9wbWVudCUyMGNvZGV8ZW58MXx8fHwxNzYzODg5ODIwfDA&ixlib=rb-4.1.0&q=80&w=1080&utm_source=figma&utm_medium=referral",
      tags: ["React", "Node.js", "MongoDB", "Stripe"],
      github: "#",
      live: "#",
    ),
    Project(
      title: "Task Management App",
      description:
          "Collaborative project management tool with real-time updates and team collaboration features",
      image:
          "https://images.unsplash.com/photo-1637968892928-705abff0e1b3?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxtb2Rlcm4lMjBkZXNpZ24lMjBwcm9qZWN0fGVufDF8fHx8MTc2MzkwNjE2Mnww&ixlib=rb-4.1.0&q=80&w=1080&utm_source=figma&utm_medium=referral",
      tags: ["TypeScript", "React", "Firebase", "Tailwind"],
      github: "#",
      live: "#",
    ),
    Project(
      title: "Social Media Dashboard",
      description:
          "Analytics dashboard for tracking social media metrics across multiple platforms",
      image:
          "https://images.unsplash.com/photo-1666723043169-22e29545675c?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxwcm9mZXNzaW9uYWwlMjB3b3Jrc3BhY2UlMjBkZXNrfGVufDF8fHx8MTc2Mzg1ODQwNXww&ixlib=rb-4.1.0&q=80&w=1080&utm_source=figma&utm_medium=referral",
      tags: ["Next.js", "PostgreSQL", "Chart.js", "API"],
      github: "#",
      live: "#",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFf9fafb), // bg-gray-50
      padding: const EdgeInsets.symmetric(vertical: 80.0), // py-20
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1200), // max-w-6xl
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              // Header Section
              _SectionHeader(),
              const SizedBox(height: 64), // mb-16
              // Projects Grid
              LayoutBuilder(
                builder: (context, constraints) {
                  int crossAxisCount = 1;
                  double aspectRatio = 0.9; // Default vertical card ratio

                  if (constraints.maxWidth > 1024) {
                    crossAxisCount = 3; // lg:grid-cols-3
                    aspectRatio = 0.75; // Taller for 3 cols
                  } else if (constraints.maxWidth > 768) {
                    crossAxisCount = 2; // md:grid-cols-2
                    aspectRatio = 0.85;
                  }

                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: projects.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: 32.0, // gap-8
                      mainAxisSpacing: 32.0,
                      childAspectRatio: aspectRatio,
                    ),
                    itemBuilder: (context, index) {
                      return ProjectCard(project: projects[index]);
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

// Header with Title, Gradient Line, and Description
class _SectionHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          "Featured Projects",
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1f2937), // text-gray-800
          ),
        ),
        const SizedBox(height: 16),
        // Gradient divider
        Container(
          width: 80,
          height: 4,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFFa855f7),
                Color(0xFFec4899),
              ], // purple-500 to pink-500
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          "Here are some of my recent projects that showcase my skills and passion for development",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 16,
            color: Color(0xFF4b5563), // text-gray-600
          ),
        ),
      ],
    );
  }
}

// Interactive Project Card
class ProjectCard extends StatefulWidget {
  final Project project;

  const ProjectCard({super.key, required this.project});

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() => _isHovering = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
        // Lift effect: hover:-translate-y-2
        transform: Matrix4.translationValues(0, _isHovering ? -8 : 0, 0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.0), // rounded-xl
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: _isHovering ? 0.2 : 0.1),
              // shadow-lg / hover:shadow-2xl
              blurRadius: _isHovering ? 24 : 10,
              offset: Offset(0, _isHovering ? 12 : 4),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        // overflow-hidden
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Image Section (aspect-video)
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // Image with Zoom Effect
                  AnimatedScale(
                    scale: _isHovering ? 1.1 : 1.0,
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeOut,
                    child: Image.network(
                      widget.project.image,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          Container(color: Colors.grey.shade300),
                    ),
                  ),
                  // Dark Gradient Overlay with Buttons
                  AnimatedOpacity(
                    opacity: _isHovering ? 1.0 : 0.0,
                    duration: const Duration(milliseconds: 300),
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [
                            Colors.black.withValues(alpha: 0.7), // from-black/60
                            Colors.transparent,
                          ],
                        ),
                      ),
                      alignment: Alignment.bottomCenter,
                      padding: const EdgeInsets.only(bottom: 24.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _IconButton(
                            icon: Icons.code, // GitHub icon replacement
                            onTap: () =>
                                debugPrint("GitHub: ${widget.project.github}"),
                          ),
                          const SizedBox(width: 16),
                          _IconButton(
                            icon: Icons.open_in_new,
                            // External Link icon replacement
                            onTap: () =>
                                debugPrint("Live: ${widget.project.live}"),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Content Section
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(24.0), // p-6
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.project.title,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1f2937),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      child: Text(
                        widget.project.description,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF4b5563), // text-gray-600
                          height: 1.5,
                        ),
                        maxLines: 4,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Tags Wrap
                    Wrap(
                      spacing: 8.0,
                      runSpacing: 8.0,
                      children: widget.project.tags
                          .map((tag) => _ProjectTag(text: tag))
                          .toList(),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Tag Widget (Gradient Pill)
class _ProjectTag extends StatelessWidget {
  final String text;

  const _ProjectTag({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999), // rounded-full
        gradient: const LinearGradient(
          colors: [
            Color(0xFFf3e8ff),
            Color(0xFFfce7f3),
          ], // purple-100 to pink-100
        ),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 12,
          color: Color(0xFF7e22ce), // purple-700
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

// Round Icon Button for overlay
class _IconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _IconButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        hoverColor: Colors.grey.shade100,
        child: Padding(
          padding: const EdgeInsets.all(10.0), // p-2 equivalent + alignment
          child: Icon(
            icon,
            size: 20,
            color: const Color(0xFF111827),
          ), // text-gray-900
        ),
      ),
    );
  }
}
