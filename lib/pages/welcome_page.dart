import 'package:flutter/material.dart';

import '../header/header.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  // State variable to manage the visibility of the profile menu
  bool _isProfileMenuOpen = false;

  void _toggleProfileMenu() {
    setState(() {
      _isProfileMenuOpen = !_isProfileMenuOpen;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                // Updated Header Section

                const SizedBox(height: 50),
                // The new "Ready to level up?" card
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 100),
                  padding: const EdgeInsets.all(30),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    gradient: const LinearGradient(
                      colors: [Color(0xFF155734), Color(0xFF165A4B), Color(0xFF1A6B53)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Ready to level up?',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              'Over 400 challenges are ready for you to take on. Earn badges and level up while you test your skills!',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 20),
                            ElevatedButton.icon(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFA1E343),
                                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(5),
                                ),
                              ),
                              icon: const Icon(Icons.play_arrow, color: Color(0xFF1C202C)),
                              label: const Text(
                                'Play now',
                                style: TextStyle(color: Color(0xFF1C202C)),
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Placeholder for the images (since images cannot be directly used from a URL)
                      Container(
                        width: 200,
                        height: 150,
                        color: Colors.transparent, // Placeholder
                        child: const Center(
                          child: Text(
                            '',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.white54),
                          ),
                        ),
                      ),
                      // Close button
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.close, color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Positioned the dropdown menu to overlay the content
          if (_isProfileMenuOpen)
            Positioned(
              top: 80, // Adjust this value to position the menu correctly
              right: 100, // Adjust this value to position the menu correctly
              child: Material(
                elevation: 8.0,
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  width: 250,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // "View Profile"
                      _buildProfileMenuItem(
                          icon: Icons.person_outline,
                          text: 'View Profile',
                          onTap: () {}),
                      // "Manage Account"
                      _buildProfileMenuItem(
                          icon: Icons.settings_outlined,
                          text: 'Manage Account',
                          onTap: () {}),
                      // "Dark Mode" with a switch
                      _buildDarkModeMenuItem(),
                      const Divider(),
                      // "Badges"
                      _buildProfileMenuItem(
                          icon: Icons.military_tech_outlined,
                          text: 'Badges',
                          onTap: () {}),
                      // "My Rooms"
                      _buildProfileMenuItem(
                          icon: Icons.meeting_room_outlined,
                          text: 'My Rooms',
                          onTap: () {}),
                      // "Access"
                      _buildProfileMenuItem(
                          icon: Icons.vpn_key_outlined,
                          text: 'Access',
                          onTap: () {}),
                      // "Give Feedback"
                      _buildProfileMenuItem(
                          icon: Icons.chat_bubble_outline,
                          text: 'Give Feedback',
                          onTap: () {}),
                      const Divider(),
                      // "Log Out"
                      _buildProfileMenuItem(
                          icon: Icons.logout, text: 'Log Out', onTap: () {}),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  // Helper widget for a single menu item with an icon and text
  Widget _buildProfileMenuItem({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        child: Row(
          children: [
            Icon(icon, color: Colors.grey[700]),
            const SizedBox(width: 16),
            Text(
              text,
              style: TextStyle(fontSize: 16, color: Colors.grey[800]),
            ),
          ],
        ),
      ),
    );
  }

  // Helper widget for the "Dark Mode" menu item with a switch
  Widget _buildDarkModeMenuItem() {
    // This is a placeholder for the dark mode logic
    bool isDarkMode = false;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(Icons.dark_mode_outlined, color: Colors.grey[700]),
              const SizedBox(width: 16),
              Text(
                'Dark Mode',
                style: TextStyle(fontSize: 16, color: Colors.grey[800]),
              ),
            ],
          ),
          Switch(
            value: isDarkMode,
            onChanged: (value) {
              setState(() {
                // Placeholder for actual dark mode logic
                isDarkMode = value;
              });
            },
            activeColor: const Color(0xFFA1E343),
            inactiveThumbColor: Colors.grey,
            inactiveTrackColor: Colors.grey[300],
          ),
        ],
      ),
    );
  }
}