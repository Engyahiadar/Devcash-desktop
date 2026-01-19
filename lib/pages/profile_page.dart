import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header Section
            Container(
              color: const Color(0xFF1C202C),
              padding: const EdgeInsets.symmetric(horizontal: 100, vertical: 20),
              child: Column(
                children: [
                  // Navigation Bar
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Text(
                            'TryHackMe',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 50),
                          // New navigation icons and text
                          Column(
                            children: [
                              IconButton(
                                onPressed: () {},
                                icon: const Icon(Icons.dashboard, color: Colors.white),
                              ),
                              const Text('Dashboard', style: TextStyle(color: Colors.white)),
                            ],
                          ),
                          const SizedBox(width: 20),
                          Column(
                            children: [
                              IconButton(
                                onPressed: () {},
                                icon: const Icon(Icons.engineering, color: Colors.white),
                              ),
                              const Text('Projects/Challenges', style: TextStyle(color: Colors.white)),
                            ],
                          ),
                          const SizedBox(width: 20),
                          Column(
                            children: [
                              IconButton(
                                onPressed: () {},
                                icon: const Icon(Icons.leaderboard, color: Colors.white),
                              ),
                              const Text('Leaderboard', style: TextStyle(color: Colors.white)),
                            ],
                          ),
                          const SizedBox(width: 20),
                          Column(
                            children: [
                              IconButton(
                                onPressed: () {},
                                icon: const Icon(Icons.military_tech, color: Colors.white),
                              ),
                              const Text('Badges', style: TextStyle(color: Colors.white)),
                            ],
                          ),
                          const SizedBox(width: 20),
                          Column(
                            children: [
                              IconButton(
                                onPressed: () {},
                                icon: const Icon(Icons.feedback, color: Colors.white),
                              ),
                              const Text('Give feedback', style: TextStyle(color: Colors.white)),
                            ],
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          IconButton(
                            onPressed: () {},
                            icon: const Icon(Icons.search, color: Colors.white),
                          ),
                          const SizedBox(width: 10),
                          IconButton(
                            onPressed: () {},
                            icon: const Icon(Icons.notifications_outlined, color: Colors.white),
                          ),
                          const SizedBox(width: 10),
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFA1E343),
                              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                            child: const Text('Go Premium'),
                          ),
                          const SizedBox(width: 10),
                          // Wrap the profile picture in a GestureDetector to handle taps
                          GestureDetector(
                            onTap: () {},
                            child: Stack(
                              children: [
                                const CircleAvatar(
                                  backgroundColor: Colors.white,
                                  child: Text('I'),
                                ),
                                Positioned(
                                  top: 0,
                                  right: 0,
                                  child: Container(
                                    width: 10,
                                    height: 10,
                                    decoration: BoxDecoration(
                                      color: Colors.green,
                                      shape: BoxShape.circle,
                                      border: Border.all(color: Colors.white, width: 2),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 80),
                ],
              ),
            ),
            // Main content body
            Container(
              color: const Color(0xFF1C202C),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 100),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Profile Info Section
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFF2D313F),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: const EdgeInsets.all(40),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Profile Picture and User Info
                          Column(
                            children: [
                              Stack(
                                children: [
                                  const CircleAvatar(
                                    backgroundColor: Colors.pink,
                                    radius: 75,
                                    child: Text('I', style: TextStyle(fontSize: 60, fontWeight: FontWeight.bold, color: Colors.white)),
                                  ),
                                  Positioned(
                                    bottom: 0,
                                    right: 0,
                                    child: Container(
                                      width: 25,
                                      height: 25,
                                      decoration: BoxDecoration(
                                        color: Colors.green,
                                        shape: BoxShape.circle,
                                        border: Border.all(color: const Color(0xFF2D313F), width: 4),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20),
                              const Row(
                                children: [
                                  Text(
                                    'darkprof55',
                                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                                  ),
                                  SizedBox(width: 10),
                                  Text(
                                    '[0x1]',
                                    style: TextStyle(fontSize: 14, color: Colors.grey),
                                  ),
                                  SizedBox(width: 5),
                                  Chip(
                                    label: Text('NEOPHYTE', style: TextStyle(color: Color(0xFF1C202C), fontSize: 12)),
                                    backgroundColor: Color(0xFFA1E343),
                                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                                  ),
                                  SizedBox(width: 5),
                                  Icon(Icons.verified, color: Colors.blue, size: 20),
                                ],
                              ),
                              const SizedBox(height: 20),
                              Row(
                                children: [
                                  _ProfileButton(icon: Icons.emoji_events, text: 'Get profile badge ID'),
                                  const SizedBox(width: 10),
                                  _ProfileButton(icon: Icons.people, text: 'Share room badges'),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(width: 80),
                          // Stats Section
                          Expanded(
                            child: GridView.count(
                              crossAxisCount: 2,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              crossAxisSpacing: 20,
                              mainAxisSpacing: 20,
                              childAspectRatio: 2.5,
                              children: [
                                _StatCard(
                                  title: 'Rank',
                                  value: '1701974',
                                  icon: Icons.emoji_events,
                                  iconColor: Colors.yellow,
                                ),
                                _StatCard(
                                  title: 'Badges',
                                  value: '0',
                                  icon: Icons.military_tech,
                                  iconColor: Colors.grey,
                                ),
                                _StatCard(
                                  title: 'Streak',
                                  value: '0',
                                  icon: Icons.flash_on,
                                  iconColor: Colors.orange,
                                ),
                                _StatCard(
                                  title: 'Completed rooms',
                                  value: '1',
                                  icon: Icons.check_circle,
                                  iconColor: Colors.green,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 40),
                    // Tab Bar
                    const Row(
                      children: [
                        _TabButton(text: 'Completed rooms', isSelected: true),
                        SizedBox(width: 20),
                        _TabButton(text: 'Certificates'),
                        SizedBox(width: 20),
                        _TabButton(text: 'Skills matrix'),
                        SizedBox(width: 20),
                        _TabButton(text: 'Badges'),
                        SizedBox(width: 20),
                        _TabButton(text: 'Created rooms'),
                        SizedBox(width: 20),
                        _TabButton(text: 'Yearly activity'),
                        SizedBox(width: 20),
                        _TabButton(text: 'Tickets'),
                      ],
                    ),
                    const SizedBox(height: 40),
                    // Rooms Grid
                    GridView.count(
                      crossAxisCount: 4,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisSpacing: 20,
                      mainAxisSpacing: 20,
                      children: [
                        _RoomCard(),
                        // Add more _RoomCard widgets here for more rooms
                      ],
                    ),
                    const SizedBox(height: 40),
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

class _ProfileButton extends StatelessWidget {
  final IconData icon;
  final String text;

  const _ProfileButton({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: () {},
      icon: Icon(icon, color: Colors.white),
      label: Text(text, style: const TextStyle(color: Colors.white)),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5),
          side: const BorderSide(color: Colors.grey),
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color iconColor;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1C202C),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Colors.grey)),
          const SizedBox(height: 5),
          Row(
            children: [
              Icon(icon, color: iconColor),
              const SizedBox(width: 10),
              Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  final String text;
  final bool isSelected;

  const _TabButton({required this.text, this.isSelected = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: isSelected
          ? const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Color(0xFFA1E343), width: 3),
        ),
      )
          : null,
      child: Text(
        text,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.grey,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }
}

class _RoomCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF2D313F),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.security, color: Colors.red, size: 50),
          const SizedBox(height: 10),
          const Text(
            'Offensive Security Intro',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 5),
          const Text(
            'Hack your first website (legally in a safe environment) and experience an ethical hacker\'s job.',
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
          const SizedBox(height: 15),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              _Tag(text: 'Easy', color: Colors.green),
              _Tag(text: 'Free', color: Colors.grey),
              _Tag(text: 'Walkthrough', color: Colors.blue),
            ],
          ),
        ],
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  final String text;
  final Color color;

  const _Tag({required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(color: color, fontSize: 10),
      ),
    );
  }
}
