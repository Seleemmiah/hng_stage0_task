import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:portfolio_app/theme/theme_notifier.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Helper function to launch URLs
  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await canLaunchUrl(uri)) {
      // You could show a SnackBar here
      debugPrint('Could not launch $url');
    } else {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeNotifier = Provider.of<ThemeNotifier>(context);
    final isDark = themeNotifier.isDarkMode;

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Developer Portfolio"),
        flexibleSpace: Container(
          // Add a subtle gradient to the AppBar
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Theme.of(context).primaryColor,
                Theme.of(context).colorScheme.secondary,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        actions: [
          // --- THE POLISHED THEME TOGGLE ---
          Switch(
            value: isDark,
            onChanged: (value) {
              themeNotifier.toggleTheme();
            },
            // ignore: deprecated_member_use
            thumbIcon: MaterialStateProperty.resolveWith<Icon?>(
              (Set<MaterialState> states) {
                if (states.contains(MaterialState.selected)) {
                  // Icon when switch is ON (Dark Mode)
                  return Icon(Icons.nightlight_round, color: Colors.grey[900]);
                }
                // Icon when switch is OFF (Light Mode)
                return const Icon(Icons.wb_sunny, color: Colors.orange);
              },
            ),
            activeTrackColor: Colors.blue[200],
            inactiveTrackColor: Colors.grey[300],
            inactiveThumbColor: Colors.white,
            activeColor: Colors.white,
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- ABOUT SECTION ---
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    // Profile Picture with a nice border
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [
                            Theme.of(context).primaryColor,
                            Theme.of(context).colorScheme.secondary,
                          ],
                        ),
                      ),
                      child: const CircleAvatar(
                        radius: 55,
                        backgroundColor: Colors.transparent,
                        child: CircleAvatar(
                          radius: 50,
                          // profile picture section

                          // 1. Create an 'assets' folder in your project root
                          // 2. Add 'profile_pic.jpg' to it
                          // 3. In pubspec.yaml, add:
                          // flutter:
                          //   assets:
                          //     - assets/profile_pic.jpg
                          // backgroundImage: AssetImage('assets/profile_pic.jpg'),
                          child: Icon(Icons.person, size: 60), // Fallback
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "Seleem Aleshinloye",
                      textAlign: TextAlign.center,
                      style: Theme.of(context)
                          .textTheme
                          .headlineMedium
                          ?.copyWith(fontSize: 15),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Mobile Developer (Flutter)",
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).primaryColor,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "Welcome to my Stage 0 project! I'm passionate about "
                      "creating clean, beautiful, and user-friendly mobile "
                      "experiences. I love learning new things and tackling challenges.",
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // --- SKILLS SECTION ---
            Text(
              "My Skills",
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Wrap(
                  spacing: 12.0,
                  runSpacing: 12.0,
                  children: [
                    // skills section
                    _buildSkillChip(context, "Flutter"),
                    _buildSkillChip(context, "Dart"),
                    _buildSkillChip(context, "Firebase"),
                    _buildSkillChip(context, "Git"),
                    _buildSkillChip(context, "UI/UX Design"),
                    _buildSkillChip(context, "Provider"),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // --- CONTACT SECTION ---
            Text(
              "Get In Touch",
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 10),
            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 24.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // link section
                    _buildSocialIcon(
                      context,
                      icon: FontAwesomeIcons.github,
                      url: "https://github.com/Seleemmiah",
                    ),
                    _buildSocialIcon(
                      context,
                      icon: FontAwesomeIcons.linkedin,
                      url:
                          "www.linkedin.com/in/seleem-aleshinloye-b596ba239?utm_source=share&utm_campaign=share_via&utm_content=profile&utm_medium=ios_app",
                    ),
                    _buildSocialIcon(
                      context,
                      icon: FontAwesomeIcons.xTwitter,
                      url:
                          "https://x.com/thegreatseleem?s=21&t=s1pHUgyA23lDsPDLO9TFbw",
                    ),
                    _buildSocialIcon(
                      context,
                      icon: FontAwesomeIcons.solidEnvelope,
                      url: "mailto:seleemaleshinloye@gmail.com",
                    ),
                  ],
                ),
              ),
            ),
          ],
        )
            // This extension animates all children of the Column!
            .animate()
            .fadeIn(duration: 600.ms, delay: 200.ms)
            .slideY(begin: 0.3, curve: Curves.easeOut),
      ),
    );
  }

  // Helper widget for Skill "chips"
  Widget _buildSkillChip(BuildContext context, String label) {
    return Chip(
      label: Text(
        label,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: Theme.of(context).brightness == Brightness.dark
                  ? Colors.black
                  : Colors.white,
            ),
      ),
      backgroundColor: Theme.of(context).colorScheme.secondary,
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
    );
  }

  // Helper widget for clickable social icons
  Widget _buildSocialIcon(BuildContext context,
      {required IconData icon, required String url}) {
    return IconButton(
      icon: FaIcon(icon),
      iconSize: 30,
      color: Theme.of(context).primaryColor,
      tooltip: url,
      onPressed: () {
        _launchURL(url);
      },
    );
  }
}
