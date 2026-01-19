import 'package:flutter/material.dart';

class LeaderboardPage extends StatelessWidget {
  const LeaderboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Navigation Bar and Header Section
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
                  // Leaderboards Title
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Leaderboards',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Welcome to the wall of fame - Here are our top 50 users.',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 50),
            // Leaderboard Filters and Main Content
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 100),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      // Filter Tabs
                      Row(
                        children: [
                          _buildFilterTab('General', isActive: true),
                          _buildFilterTab('King of the Hill'),
                          _buildFilterTab('All time'),
                          _buildFilterTab('Monthly'),
                          _buildCountryDropdown('Syria'),
                        ],
                      ),
                      const Text(
                        'You are rank #30',
                        style: TextStyle(
                          color: Color(0xFFC0F055),
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),
                  // My Rank Card
                  _buildMyRankCard(),
                  const SizedBox(height: 20),
                  // Top 5 Users Grid
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildTopUserCard(
                        rank: 1,
                        username: 'mr.hkr',
                        handle: '[0x7][ADEPT]',
                        points: '3588',
                        rooms: '48',
                        country: 'Syria',
                        avatarColor: const Color(0xFFF09848),
                      ),
                      _buildTopUserCard(
                        rank: 2,
                        username: 'GhenaZaidi',
                        handle: '[0x9][MAGE]',
                        points: '9993',
                        rooms: '87',
                        country: 'Syria',
                        avatarColor: const Color(0xFF8B5CF6),
                      ),
                      _buildTopUserCard(
                        rank: 3,
                        username: 'Mohamad.AlSahli',
                        handle: '[0x9][MAGE]',
                        points: '8189',
                        rooms: '95',
                        country: 'Syria',
                        avatarColor: const Color(0xFFEF4444),
                      ),
                      _buildTopUserCard(
                        rank: 4,
                        username: 'samikh',
                        handle: '[0x8][HACKER]',
                        points: '6391',
                        rooms: '62',
                        country: 'Syria',
                        avatarColor: const Color(0xFF65A30D),
                      ),
                      _buildTopUserCard(
                        rank: 5,
                        username: 'You.youuuuu111',
                        handle: '[0x5][VISIONARY]',
                        points: '1784',
                        rooms: '28',
                        country: 'Syria',
                        avatarColor: const Color(0xFFF97316),
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),
                  // Leaderboard Table
                  _buildLeaderboardTable(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterTab(String text, {bool isActive = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      margin: const EdgeInsets.symmetric(horizontal: 5),
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFF4C4F5A) : const Color(0xFF282C36),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: isActive ? const Color(0xFFC0F055) : Colors.white,
        ),
      ),
    );
  }

  Widget _buildCountryDropdown(String country) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      margin: const EdgeInsets.symmetric(horizontal: 5),
      decoration: BoxDecoration(
        color: const Color(0xFF282C36),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Row(
        children: [
          const Icon(Icons.arrow_drop_down, color: Colors.white),
          const SizedBox(width: 5),
          Text(
            country,
            style: const TextStyle(color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget _buildMyRankCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF4C4F5A),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFA1E343), width: 2),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFF6B7280),
            ),
            child: const Center(
              child: Text(
                '1',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ),
          ),
          const SizedBox(width: 20),
          // User Info
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'BelalHaydor',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              Text(
                '[0xC][GURU]',
                style: TextStyle(
                  color: Colors.white54,
                  fontSize: 16,
                ),
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  Text(
                    'Points: ',
                    style: TextStyle(color: Colors.white),
                  ),
                  Text(
                    '19532',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(width: 20),
                  Text(
                    'Rooms in: ',
                    style: TextStyle(color: Colors.white),
                  ),
                  Text(
                    '164',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(width: 20),
                  Text(
                    'Country:',
                    style: TextStyle(color: Colors.white),
                  ),
                  SizedBox(width: 5),
                  // Placeholder for country flag
                  Icon(Icons.flag, color: Colors.white),
                ],
              ),
            ],
          ),
          const Spacer(),
          // Crown Icon
          const Icon(
            Icons.military_tech,
            color: Color(0xFFC0F055),
            size: 80,
          ),
        ],
      ),
    );
  }

  Widget _buildTopUserCard({
    required int rank,
    required String username,
    required String handle,
    required String points,
    required String rooms,
    required String country,
    required Color avatarColor,
  }) {
    return Container(
      width: 200,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF282C36),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Text(
            '$rank',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 24,
            ),
          ),
          const SizedBox(height: 10),
          CircleAvatar(
            backgroundColor: avatarColor,
            radius: 30,
            child: Text(
              username.substring(0, 1).toUpperCase(),
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            username,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          Text(
            handle,
            style: const TextStyle(
              color: Colors.white54,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Points:', style: TextStyle(color: Colors.white54)),
                  Text(points, style: const TextStyle(color: Colors.white)),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text('Rooms in:', style: TextStyle(color: Colors.white54)),
                  Text(rooms, style: const TextStyle(color: Colors.white)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Country:', style: TextStyle(color: Colors.white54)),
              const SizedBox(width: 5),
              Text(country, style: const TextStyle(color: Colors.white)),
              const SizedBox(width: 5),
              // Placeholder for country flag
              const Icon(Icons.flag, color: Colors.white),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLeaderboardTable() {
    // Sample data
    final List<Map<String, dynamic>> users = [
      {
        'rank': 6,
        'username': 'X0Reda',
        'handle': '[0x8][HACKER]',
        'country': 'Syria',
        'points': 7032,
        'rooms': 89,
        'avatarColor': const Color(0xFFF09848),
      },
      {
        'rank': 7,
        'username': 'zackrage',
        'handle': '[0x8][HACKER]',
        'country': 'Syria',
        'points': 4070,
        'rooms': 57,
        'avatarColor': const Color(0xFF8B5CF6),
      },
      {
        'rank': 8,
        'username': 'ibrahim07O',
        'handle': '[0x9][MAGE]',
        'country': 'Syria',
        'points': 8021,
        'rooms': 79,
        'avatarColor': const Color(0xFFEF4444),
      },
      {
        'rank': 9,
        'username': 'You.youuuuu111',
        'handle': '[0x5][VISIONARY]',
        'country': 'Syria',
        'points': 1784,
        'rooms': 28,
        'avatarColor': const Color(0xFFF97316),
      },
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: const Color(0xFF282C36),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          // Table Header
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Row(
              children: const [
                SizedBox(width: 50),
                Expanded(flex: 2, child: Text('Rank', style: TextStyle(color: Colors.white))),
                Expanded(flex: 6, child: Text('Username', style: TextStyle(color: Colors.white))),
                Expanded(flex: 3, child: Text('Country', style: TextStyle(color: Colors.white))),
                Expanded(flex: 2, child: Text('Points', style: TextStyle(color: Colors.white))),
                Expanded(flex: 2, child: Text('Rooms', style: TextStyle(color: Colors.white))),
              ],
            ),
          ),
          const Divider(color: Color(0xFF4C4F5A), height: 1),
          // Table Rows
          ...users.map((user) => _buildTableRow(user)).toList(),
        ],
      ),
    );
  }

  Widget _buildTableRow(Map<String, dynamic> user) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          const SizedBox(width: 50),
          Expanded(flex: 2, child: Text('${user['rank']}', style: const TextStyle(color: Colors.white))),
          Expanded(
            flex: 6,
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: user['avatarColor'],
                  radius: 20,
                  child: Text(
                    user['username'][0].toUpperCase(),
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(user['username'], style: const TextStyle(color: Colors.white)),
                    Text(user['handle'], style: const TextStyle(color: Colors.white54, fontSize: 12)),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            flex: 3,
            child: Row(
              children: [
                const Icon(Icons.flag, color: Colors.white),
                const SizedBox(width: 5),
                Text(user['country'], style: const TextStyle(color: Colors.white)),
              ],
            ),
          ),
          Expanded(flex: 2, child: Text('${user['points']}', style: const TextStyle(color: Colors.white))),
          Expanded(flex: 2, child: Text('${user['rooms']}', style: const TextStyle(color: Colors.white))),
        ],
      ),
    );
  }
}
