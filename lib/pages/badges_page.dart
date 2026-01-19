import 'package:flutter/material.dart';


class BadgesPage extends StatefulWidget {
  const BadgesPage({super.key});

  @override
  State<BadgesPage> createState() => _BadgesPageState();
}

class _BadgesPageState extends State<BadgesPage> {
  // Dummy data for the badge cards
  final List<Map<String, dynamic>> badges = [
    {
      'title': '7 Day Streak',
      'description': 'Achieving a 7 day hacking streak',
      'rarity': 'Common',
      'percentage': '21.1%',
      'color': const Color(0xFF2563EB), // Blue for Common
    },
    {
      'title': 'Silver League',
      'description': 'Silver League 1st place',
      'rarity': 'Rare',
      'percentage': '1.2%',
      'color': const Color(0xFF10B981), // Green for Rare
    },
    {
      'title': '180 Day Streak',
      'description': 'Hacking for 180 days in a row',
      'rarity': 'Rare',
      'percentage': '1.6%',
      'color': const Color(0xFF10B981),
    },
    {
      'title': '3 Million Legend',
      'description': 'Was a legend and solved any room in the 3 Million Users Special Module!',
      'rarity': 'Rare',
      'percentage': '2%',
      'color': const Color(0xFF10B981),
    },
    {
      'title': 'Bronze League',
      'description': 'Bronze League 1st place',
      'rarity': 'Rare',
      'percentage': '3%',
      'color': const Color(0xFF10B981),
    },
    {
      'title': '90 Day Streak',
      'description': 'Hacking for 90 days in a row',
      'rarity': 'Rare',
      'percentage': '3.3%',
      'color': const Color(0xFF10B981),
    },
    {
      'title': '30 Day Streak',
      'description': 'Hacking for 30 days solid',
      'rarity': 'Rare',
      'percentage': '8.9%',
      'color': const Color(0xFF10B981),
    },
    {
      'title': '1500 Day Streak',
      'description': 'Hacking for 1500 days in a row',
      'rarity': 'Epic',
      'percentage': '0%',
      'color': const Color(0xFF9333EA), // Purple for Epic
    },
    {
      'title': 'Monthly Hacker',
      'description': 'Being the top hacker of the month',
      'rarity': 'Epic',
      'percentage': '0%',
      'color': const Color(0xFF9333EA),
    },
    {
      'title': '1250 Day Streak',
      'description': 'Hacking for 1250 days in a row',
      'rarity': 'Epic',
      'percentage': '0.1%',
      'color': const Color(0xFF9333EA),
    },
    {
      'title': '1000 Day Streak',
      'description': 'Hacking for 1000 days in a row',
      'rarity': 'Epic',
      'percentage': '0.1%',
      'color': const Color(0xFF9333EA),
    },
    {
      'title': 'Diamond League',
      'description': 'Diamond League 1st place',
      'rarity': 'Legendary',
      'percentage': '0%',
      'color': const Color(0xFFCA8A04), // Yellow for Legendary
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header Section - Recreated from user's code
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
                          Stack(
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
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 80),
                ],
              ),
            ),
            const SizedBox(height: 50),
            // Badges Page Content
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 100, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Badges Header Section
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 64),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1C202C),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          spreadRadius: 2,
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Stack(
                      children: [
                        // Background pattern (simplified)
                        Positioned.fill(
                          child: Opacity(
                            opacity: 0.05,
                            child: OverflowBox(
                              maxWidth: double.infinity,
                              maxHeight: double.infinity,
                              child: Transform.rotate(
                                angle: 0.523599, // 30 degrees in radians
                                child: Image.asset(
                                  'assets/hexagon_pattern.png', // Placeholder for hexagon pattern
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const [
                                Text(
                                  'Badges',
                                  style: TextStyle(
                                    fontSize: 48,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                SizedBox(height: 10),
                                Text(
                                  'Earn TryHackMe badges by completing rooms. The more you hack, the more badges you earn!',
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: const [
                                Text(
                                  '0 / 96',
                                  style: TextStyle(
                                    fontSize: 48,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  'Badges Earned',
                                  style: TextStyle(
                                    fontSize: 20,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),

                  // Filters Section
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          // Status Dropdown
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: 'Status',
                                items: <String>['Status', 'Owned', 'Unowned'].map((String value) {
                                  return DropdownMenuItem<String>(
                                    value: value,
                                    child: Text(value),
                                  );
                                }).toList(),
                                onChanged: (String? newValue) {},
                                style: const TextStyle(color: Colors.white),
                                dropdownColor: const Color(0xFF1C202C),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          // Rarity Dropdown
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: 'Rarity',
                                items: <String>['Rarity', 'Common', 'Rare', 'Epic', 'Legendary'].map((String value) {
                                  return DropdownMenuItem<String>(
                                    value: value,
                                    child: Text(value),
                                  );
                                }).toList(),
                                onChanged: (String? newValue) {},
                                style: const TextStyle(color: Colors.white),
                                dropdownColor: const Color(0xFF1C202C),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          // Category Dropdown
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: 'Category',
                                items: <String>['Category', 'Learning Milestones', 'Capture the Flag', 'Offensive Security'].map((String value) {
                                  return DropdownMenuItem<String>(
                                    value: value,
                                    child: Text(value),
                                  );
                                }).toList(),
                                onChanged: (String? newValue) {},
                                style: const TextStyle(color: Colors.white),
                                dropdownColor: const Color(0xFF1C202C),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const Text(
                        '0 of 18 earned',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),

                  // Badges Grid
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      crossAxisSpacing: 32,
                      mainAxisSpacing: 32,
                      childAspectRatio: 0.7,
                    ),
                    itemCount: badges.length,
                    itemBuilder: (context, index) {
                      final badge = badges[index];
                      return BadgeCard(
                        title: badge['title'],
                        description: badge['description'],
                        rarity: badge['rarity'],
                        percentage: badge['percentage'],
                        color: badge['color'],
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BadgeCard extends StatelessWidget {
  final String title;
  final String description;
  final String rarity;
  final String percentage;
  final Color color;

  const BadgeCard({
    Key? key,
    required this.title,
    required this.description,
    required this.rarity,
    required this.percentage,
    required this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF1C202C),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.transparent, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch, // Use stretch to fill the width for horizontal centering
        children: [
          Center( // Center the badge image
            child: Container(
              width: 100,
              height: 100,
              color: Colors.grey[800],
              child: const Center(
                child: Text(
                  'Badge',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.grey,
            ),
            textAlign: TextAlign.center,
          ),
          const Spacer(), // Use a Spacer to push the last element to the bottom
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '$rarity $percentage',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
