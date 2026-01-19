import 'package:flutter/material.dart';

class ProjectsPage extends StatelessWidget {
  const ProjectsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 100),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Challenges',
                    style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.black87),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              _buildProgressBar(),
                              const SizedBox(width: 20),
                              const Text(
                                '0/439',
                                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                              ),
                              const Text(' Challenges'),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              _buildChallengeStats('0', '152', 'Easy'),
                              const SizedBox(width: 50),
                              _buildChallengeStats('0', '201', 'Medium'),
                              const SizedBox(width: 50),
                              _buildChallengeStats('0', '86', 'Hard'),
                            ],
                          ),
                        ],
                      ),
                      Image.network(
                        'https://placehold.co/250x250/A1E343/000000?text=GRAPH',
                        width: 250,
                        height: 250,
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),
                  Row(
                    children: [
                      _buildTab('Learn', isActive: false),
                      const SizedBox(width: 20),
                      _buildTab('Challenges', isActive: true),
                      const SizedBox(width: 20),
                      _buildTab('Search', isActive: false),
                    ],
                  ),
                  const SizedBox(height: 30),
                  const Text(
                    'Find content by a keyword...',
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5),
                              borderSide: BorderSide.none,
                            ),
                            filled: true,
                            fillColor: const Color(0xFFEFEFEF),
                          ),
                        ),
                      ),
                      const SizedBox(width: 20),
                      _buildDropdown('Type'),
                      const SizedBox(width: 10),
                      _buildDropdown('Sort by'),
                      const SizedBox(width: 10),
                      _buildDropdown('Difficulty'),
                      const SizedBox(width: 10),
                      _buildDropdown('Status'),
                      const SizedBox(width: 10),
                      _buildDropdown('Subscription type'),
                    ],
                  ),
                  const SizedBox(height: 50),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text('Recommended for you', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                          SizedBox(height: 5),
                          Text('Here are some other challenges we think you\'ll like.'),
                        ],
                      ),
                      Row(
                        children: const [
                          Icon(Icons.refresh, color: Color(0xFFA1E343)),
                          SizedBox(width: 5),
                          Text('Show More', style: TextStyle(color: Color(0xFFA1E343))),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  _buildMainChallengeCard(),
                  const SizedBox(height: 40),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildSmallChallengeCard('Pickle Rick', 'Easy', '30 mins', 'https://placehold.co/80x80/EFEFEF/000000?text=ICON'),
                      _buildSmallChallengeCard('Dig Dug', 'Easy', '20 mins', 'https://placehold.co/80x80/EFEFEF/000000?text=ICON'),
                      _buildSmallChallengeCard('CyberHeroes', 'Easy', '15 mins', 'https://placehold.co/80x80/EFEFEF/000000?text=ICON'),
                      _buildSmallChallengeCard('Lookup', 'Easy', '60 mins', 'https://placehold.co/80x80/EFEFEF/000000?text=ICON'),
                    ],
                  ),
                  const SizedBox(height: 40),
                  const Text('5 minute hacks', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 5),
                  const Text('Find the weak spot and you\'re done. These are quick wins with a clear path and minimal resistance.'),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildSmallChallengeCard('Evil-GPT v2', 'Easy', '20 mins', 'https://placehold.co/80x80/EFEFEF/000000?text=ICON'),
                      _buildSmallChallengeCard('Evil-GPT', 'Easy', '20 mins', 'https://placehold.co/80x80/EFEFEF/000000?text=ICON'),
                      _buildSmallChallengeCard('The Game', 'Easy', '10 mins', 'https://placehold.co/80x80/EFEFEF/000000?text=ICON'),
                      _buildSmallChallengeCard('W1seGuy', 'Easy', '5 mins', 'https://placehold.co/80x80/EFEFEF/000000?text=ICON'),
                    ],
                  ),
                  const SizedBox(height: 40),
                  _buildHardChallenges(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressBar() {
    return Container(
      width: 250,
      height: 10,
      decoration: BoxDecoration(
        color: const Color(0xFFE0E0E0),
        borderRadius: BorderRadius.circular(5),
      ),
      child: FractionallySizedBox(
        alignment: Alignment.centerLeft,
        widthFactor: 0.0, // Represents 0% completion
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFFA1E343),
            borderRadius: BorderRadius.circular(5),
          ),
        ),
      ),
    );
  }

  Widget _buildChallengeStats(String count, String total, String type) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(
              count,
              style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            Text(
              '/$total',
              style: const TextStyle(fontSize: 20, color: Colors.grey),
            ),
          ],
        ),
        Text(
          type,
          style: const TextStyle(color: Colors.grey),
        ),
      ],
    );
  }

  Widget _buildTab(String text, {required bool isActive}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: isActive ? Colors.white : Colors.transparent,
        borderRadius: BorderRadius.circular(5),
        border: Border.all(
          color: isActive ? Colors.black : Colors.transparent,
          width: isActive ? 1.0 : 0.0,
        ),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: isActive ? Colors.black : Colors.grey,
        ),
      ),
    );
  }

  Widget _buildDropdown(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFEFEFEF),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Row(
        children: [
          Text(text),
          const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
        ],
      ),
    );
  }

  Widget _buildMainChallengeCard() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1C202C),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(40.0),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Neighbour',
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Check out our new cloud service, Authentication Anywhere. Can you find other user\'s secrets?',
                    style: TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      const Icon(Icons.signal_cellular_alt, color: Color(0xFFA1E343)),
                      const Text(' Easy', style: TextStyle(color: Color(0xFFA1E343))),
                      const SizedBox(width: 20),
                      const Icon(Icons.access_time, color: Color(0xFFA1E343)),
                      const Text(' 4 mins', style: TextStyle(color: Color(0xFFA1E343))),
                      const SizedBox(width: 20),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: const Color(0xFF2E3547),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: const Text('Linux', style: TextStyle(color: Colors.white)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.play_circle_filled, color: Colors.white),
                    label: const Text('Play now', style: TextStyle(color: Colors.white)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFA1E343),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Image.network(
              'https://placehold.co/200x200/4CAF50/FFFFFF?text=Building',
              width: 200,
              height: 200,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSmallChallengeCard(String title, String difficulty, String time, String imageUrl) {
    return Container(
      width: 250,
      height: 250,
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        children: [
          Image.network(imageUrl, height: 120),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 5),
                Row(
                  children: [
                    const Icon(Icons.signal_cellular_alt, size: 16, color: Colors.grey),
                    Text(' $difficulty', style: const TextStyle(color: Colors.grey)),
                    const SizedBox(width: 10),
                    const Icon(Icons.access_time, size: 16, color: Colors.grey),
                    Text(' $time', style: const TextStyle(color: Colors.grey)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHardChallenges() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Hard Challenges', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 5),
        const Text('A layered challenge with little guidance full of chained vulnerabilities that demand sharp reasoning. Don\'t count on too many hints!'),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildSmallChallengeCard('Royal Router', 'Hard', '90 mins', 'https://placehold.co/80x80/EFEFEF/000000?text=ICON'),
            _buildSmallChallengeCard('Sequel Dump', 'Hard', '30 mins', 'https://placehold.co/80x80/EFEFEF/000000?text=ICON'),
            _buildSmallChallengeCard('Honeynet Collapse CTF', 'Hard', '360 mins', 'https://placehold.co/80x80/EFEFEF/000000?text=ICON'),
            _buildSmallChallengeCard('Precision', 'Hard', '45 mins', 'https://placehold.co/80x80/EFEFEF/000000?text=ICON'),
          ],
        ),
      ],
    );
  }
}
