import 'package:flutter/material.dart';

// --- Data Models and Constants ---

class SocialLink {
  final IconData icon;
  final String href;
  final String label;

  const SocialLink({required this.icon, required this.href, required this.label});
}

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  // 1. Form State Management using TextEditingControllers
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final List<SocialLink> socialLinks = [
    // Mapping Lucide icons to approximate Material Icons
    const SocialLink(icon: Icons.email_outlined, href: "mailto:your.email@example.com", label: "Email"),
    const SocialLink(icon: Icons.dataset_linked, href: "#", label: "LinkedIn"),
    const SocialLink(icon: Icons.code, href: "#", label: "GitHub"),
    const SocialLink(icon: Icons.alternate_email, href: "#", label: "Twitter"),
  ];

  // 2. Form Submission Logic
  void _handleSubmit() {
    if (_formKey.currentState!.validate()) {
      // Simulate form submission logic
      final formData = {
        'name': _nameController.text,
        'email': _emailController.text,
        'message': _messageController.text,
      };

      // Print data to console (simulating console.log)
      debugPrint('Form submitted: $formData');

      // Replace forbidden alert() with a SnackBar for user feedback
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Thank you for your message! I'll get back to you soon."),
          duration: Duration(seconds: 3),
          backgroundColor: Color(0xFF9333ea), // purple-600
        ),
      );

      // Clear the form fields
      _nameController.clear();
      _emailController.clear();
      _messageController.clear();
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Determine if the screen is wide enough for the two-column layout (md:grid-cols-2)
    final isDesktop = MediaQuery.of(context).size.width > 768;

    return Container(
      // Mimics 'py-20 bg-gray-50'
      color: const Color(0xFFf9fafb),
      padding: const EdgeInsets.symmetric(vertical: 80.0),
      child: Center(
        child: Container(
          // Mimics 'max-w-4xl mx-auto'
          constraints: const BoxConstraints(maxWidth: 900),
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              // --- Header Section (text-center mb-16) ---
              const Padding(
                padding: EdgeInsets.only(bottom: 64.0),
                child: Column(
                  children: [
                    Text(
                      "Get In Touch",
                      style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF1f2937)),
                    ),
                    SizedBox(height: 8),
                    // Gradient Divider
                    _GradientDivider(),
                    SizedBox(height: 16), // mt-4
                    Text(
                      "Have a project in mind? Let's work together to bring your ideas to life",
                      style: TextStyle(fontSize: 16, color: Color(0xFF4b5563)), // text-gray-600
                    ),
                  ],
                ),
              ),

              // --- Main Content (grid md:grid-cols-2 gap-12) ---
              isDesktop
                  ? Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: _ContactForm(formKey: _formKey, nameController: _nameController, emailController: _emailController, messageController: _messageController, handleSubmit: _handleSubmit)),
                  const SizedBox(width: 48), // gap-12 (approx)
                  Expanded(child: _SocialLinks(socialLinks: socialLinks)),
                ],
              )
                  : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _ContactForm(formKey: _formKey, nameController: _nameController, emailController: _emailController, messageController: _messageController, handleSubmit: _handleSubmit),
                  const SizedBox(height: 48), // gap-12 (approx)
                  _SocialLinks(socialLinks: socialLinks),
                ],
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
            Color(0xFFa855f7), // purple-500
            Color(0xFFec4899), // pink-500
          ],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
    );
  }
}

// Reusable custom text input field
class _CustomInputField extends StatelessWidget {
  final String label;
  final String placeholder;
  final TextEditingController controller;
  final bool isMultiLine;
  final String? Function(String?)? validator;
  final TextInputType keyboardType;

  const _CustomInputField({
    required this.label,
    required this.placeholder,
    required this.controller,
    this.isMultiLine = false,
    this.validator,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    // Simulates 'block text-sm mb-2 text-gray-700'
    const labelStyle = TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Color(0xFF374151)); // text-gray-700

    // Simulates Tailwind input styling
    const inputBorder = OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(8.0)), // rounded-lg
      borderSide: BorderSide(color: Color(0xFFd1d5db), width: 1.0), // border border-gray-300
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 8.0), // mb-2
          child: Text(label, style: labelStyle),
        ),
        TextFormField(
          controller: controller,
          maxLines: isMultiLine ? 5 : 1,
          keyboardType: isMultiLine ? TextInputType.multiline : keyboardType,
          validator: validator,
          cursorColor: const Color(0xFF9333ea), // purple-600
          decoration: InputDecoration(
            hintText: placeholder,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12), // px-4 py-3
            filled: true,
            fillColor: Colors.white,
            border: inputBorder,
            enabledBorder: inputBorder,
            focusedBorder: inputBorder.copyWith(
              borderSide: const BorderSide(color: Color(0xFFa855f7), width: 2.0), // focus:ring-2 focus:ring-purple-500
            ),
          ),
        ),
      ],
    );
  }
}

// Contact Form
class _ContactForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController messageController;
  final VoidCallback handleSubmit;

  const _ContactForm({
    required this.formKey,
    required this.nameController,
    required this.emailController,
    required this.messageController,
    required this.handleSubmit,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(bottom: 24.0), // mb-6
          child: Text(
            "Send me a message",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF1f2937)), // h3
          ),
        ),
        Form(
          key: formKey,
          child: Column(
            children: [
              // Name Input
              _CustomInputField(
                label: "Name",
                placeholder: "Your name",
                controller: nameController,
                validator: (value) => value!.isEmpty ? 'Please enter your name' : null,
              ),
              const SizedBox(height: 16), // space-y-4

              // Email Input
              _CustomInputField(
                label: "Email",
                placeholder: "your.email@example.com",
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value!.isEmpty) return 'Please enter your email';
                  if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) return 'Enter a valid email';
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Message Input
              _CustomInputField(
                label: "Message",
                placeholder: "Tell me about your project...",
                controller: messageController,
                isMultiLine: true,
                validator: (value) => value!.isEmpty ? 'Please enter a message' : null,
              ),
              const SizedBox(height: 16),

              // Submit Button
              _SubmitButton(onPressed: handleSubmit),
            ],
          ),
        ),
      ],
    );
  }
}

// Submit Button with Gradient and Hover Effect
class _SubmitButton extends StatefulWidget {
  final VoidCallback onPressed;
  const _SubmitButton({required this.onPressed});

  @override
  State<_SubmitButton> createState() => __SubmitButtonState();
}

class __SubmitButtonState extends State<_SubmitButton> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() => _isHovering = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: double.infinity, // w-full
        // Mimics hover:-translate-y-0.5
        transform: Matrix4.translationValues(0, _isHovering ? -2 : 0, 0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.0), // rounded-lg
          gradient: const LinearGradient(
            colors: [Color(0xFFa855f7), Color(0xFFec4899)], // from-purple-500 to-pink-500
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          // Mimics hover:shadow-lg hover:shadow-purple-500/50
          boxShadow: _isHovering
              ? [
            BoxShadow(
              color: const Color(0xFFa855f7).withValues(alpha: 0.5),
              blurRadius: 10,
              spreadRadius: 2,
            ),
          ]
              : null,
        ),
        child: MaterialButton(
          onPressed: widget.onPressed,
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12), // px-8 py-3
          color: Colors.transparent, // Important for showing the gradient background
          elevation: 0,
          hoverElevation: 0,
          splashColor: Colors.white.withValues(alpha: 0.2),
          child: const Text(
            "Send Message",
            style: TextStyle(
              color: Colors.white, // text-white
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}

// Social Links Section
class _SocialLinks extends StatelessWidget {
  final List<SocialLink> socialLinks;
  const _SocialLinks({required this.socialLinks});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(bottom: 24.0), // mb-6
          child: Text(
            "Connect with me",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF1f2937)), // h3
          ),
        ),
        const Padding(
          padding: EdgeInsets.only(bottom: 32.0), // mb-8
          child: Text(
            "I'm always interested in hearing about new projects and opportunities. "
                "Whether you have a question or just want to say hi, feel free to reach out!",
            style: TextStyle(fontSize: 16, color: Color(0xFF4b5563)), // text-gray-600
          ),
        ),
        // Social Link List (space-y-4)
        Column(
          children: socialLinks.map((link) => Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: _SocialLinkTile(link: link),
          )).toList(),
        ),
      ],
    );
  }
}

// Single Social Link Tile with Hover Effect
class _SocialLinkTile extends StatefulWidget {
  final SocialLink link;
  const _SocialLinkTile({required this.link});

  @override
  State<_SocialLinkTile> createState() => __SocialLinkTileState();
}

class __SocialLinkTileState extends State<_SocialLinkTile> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() => _isHovering = false),
      child: GestureDetector(
        onTap: () {
          // In a real app, use a package like 'url_launcher' here
          debugPrint('Navigating to: ${widget.link.href}');
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300), // transition-all duration-300
          padding: const EdgeInsets.all(16.0), // p-4
          decoration: BoxDecoration(
            color: Colors.white, // bg-white
            borderRadius: BorderRadius.circular(8.0), // rounded-lg
            // Mimics hover:bg-gradient-to-r hover:from-purple-50 hover:to-pink-50
            gradient: _isHovering
                ? const LinearGradient(
              colors: [Color(0xFFf5f3ff), Color(0xFFfdf2f8)], // purple-50, pink-50
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            )
                : null,
          ),
          child: Row(
            children: [
              // Icon Container
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: 48, // w-12
                height: 48, // h-12
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.0), // rounded-lg
                  gradient: const LinearGradient(
                    colors: [Color(0xFFa855f7), Color(0xFFec4899)], // from-purple-500 to-pink-500
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                // Mimics group-hover:scale-110
                transform: Matrix4.identity()..scale(_isHovering ? 1.1 : 1.0),
                alignment: Alignment.center,
                child: Icon(
                  widget.link.icon,
                  size: 24, // w-6 h-6
                  color: Colors.white, // text-white
                ),
              ),
              const SizedBox(width: 16), // gap-4
              // Label
              Text(
                widget.link.label,
                style: const TextStyle(
                  fontSize: 16,
                  color: Color(0xFF374151), // text-gray-700
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- Example usage (for testing) ---
/*
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: SingleChildScrollView(
          child: ContactSection(),
        ),
      ),
    );
  }
}
*/