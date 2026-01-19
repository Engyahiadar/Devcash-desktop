import 'package:flutter/material.dart';

class ManageAccountPage extends StatefulWidget {
  const ManageAccountPage({super.key});

  @override
  _ManageAccountPageState createState() => _ManageAccountPageState();
}

class _ManageAccountPageState extends State<ManageAccountPage> {
  int _selectedTab = 0;
  final List<String> _tabs = [
    'Account Details',
    'Occupation Details',
    'Social Information',
    'Technical Ability',
    'Delete Account'
  ];

  void _toggleProfileMenu() {
    // Handle profile menu toggle
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header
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
                          // Navigation icons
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
                          GestureDetector(
                            onTap: _toggleProfileMenu,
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
            // Main Content
            Container(
              color: const Color(0xFF1C202C),
              padding: const EdgeInsets.symmetric(horizontal: 100, vertical: 20),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Sidebar
                  Container(
                    width: 250,
                    decoration: BoxDecoration(
                      color: const Color(0xFF252A39),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Column(
                      children: List.generate(_tabs.length, (index) {
                        return ListTile(
                          title: Text(
                            _tabs[index],
                            style: TextStyle(
                              color: _selectedTab == index ? Colors.white : Colors.grey,
                              fontWeight: _selectedTab == index ? FontWeight.bold : FontWeight.normal,
                            ),
                          ),
                          onTap: () {
                            setState(() {
                              _selectedTab = index;
                            });
                          },
                        );
                      }),
                    ),
                  ),
                  const SizedBox(width: 20),
                  // Main Content Area
                  Expanded(
                    child: _buildContent(_selectedTab),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContent(int tabIndex) {
    switch (tabIndex) {
      case 0:
        return _buildAccountDetails();
      case 1:
        return _buildOccupationDetails();
      case 2:
        return _buildSocialInformation();
      case 3:
        return _buildTechnicalAbility();
      case 4:
        return _buildDeleteAccount();
      default:
        return _buildAccountDetails();
    }
  }

  Widget _buildAccountDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Manage account',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            TextButton(
              onPressed: () {},
              child: const Text(
                'Subscription',
                style: TextStyle(color: Colors.blue),
              ),
            ),
            const SizedBox(width: 20),
            TextButton(
              onPressed: () {},
              child: const Text(
                'CTF Teams',
                style: TextStyle(color: Colors.blue),
              ),
            ),
          ],
        ),
        const Divider(color: Colors.grey),
        const SizedBox(height: 20),
        const Text(
          'General Information',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            const CircleAvatar(
              radius: 30,
              backgroundColor: Colors.grey,
              child: Icon(Icons.person, color: Colors.white),
            ),
            const SizedBox(width: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Upload Avatar',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  'Max size 2mb. Formsize: JPG, PNG.',
                  style: TextStyle(color: Colors.grey),
                ),
                ElevatedButton(
                  onPressed: () {},
                  child: const Text('Choose Image'),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 20),
        const Divider(color: Colors.grey),
        const SizedBox(height: 20),
        const Text(
          'Username',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        const Text(
          'darkprof55',
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
        const SizedBox(height: 20),
        const Text(
          'Blography',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        TextFormField(
          initialValue: 'Write a short summary about yourself...',
          maxLines: 3,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey.shade700),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey.shade700),
            ),
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Email Address',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        const Text(
          'darkprof55@gmail.com',
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
        const SizedBox(height: 40),
        ElevatedButton(
          onPressed: () {},
          child: const Text('Save Changes'),
        ),
      ],
    );
  }

  Widget _buildOccupationDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Occupation Details',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            TextButton(
              onPressed: () {},
              child: const Text(
                'Subscription',
                style: TextStyle(color: Colors.blue),
              ),
            ),
            const SizedBox(width: 20),
            TextButton(
              onPressed: () {},
              child: const Text(
                'CTF Teams',
                style: TextStyle(color: Colors.blue),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        const Text(
          'I am a...*',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Radio(value: 0, groupValue: 0, onChanged: (value) {}),
            const Text('Student / Intern', style: TextStyle(color: Colors.white)),
          ],
        ),
        const SizedBox(height: 20),
        const Text(
          'Full Name*',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        TextFormField(
          initialValue: 'IBBAHIM ALAHMAR',
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey.shade700),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey.shade700),
            ),
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Institution Name*',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        TextFormField(
          initialValue: 'Institution Name',
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey.shade700),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey.shade700),
            ),
          ),
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: () {},
          child: const Text('Save Changes'),
        ),
        const Divider(color: Colors.grey),
        const SizedBox(height: 20),
        const Text(
          'Institution Type*',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        DropdownButtonFormField(
          value: 'Choose type',
          items: ['Choose type', 'University', 'College', 'School'].map((String value) {
            return DropdownMenuItem(
              value: value,
              child: Text(value, style: const TextStyle(color: Colors.white)),
            );
          }).toList(),
          onChanged: (value) {},
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey.shade700),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey.shade700),
            ),
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Phone number',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        TextFormField(
          initialValue: 'e.g., +44',
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey.shade700),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey.shade700),
            ),
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Social Information',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        GridView(
          shrinkWrap: true,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 3,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
          ),
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('X Username', style: TextStyle(color: Colors.white)),
                TextFormField(
                  initialValue: '...',
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade700),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade700),
                    ),
                  ),
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Instagram Username', style: TextStyle(color: Colors.white)),
                TextFormField(
                  initialValue: '...',
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade700),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade700),
                    ),
                  ),
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Github Username', style: TextStyle(color: Colors.white)),
                TextFormField(
                  initialValue: '...',
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade700),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade700),
                    ),
                  ),
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Personal Website', style: TextStyle(color: Colors.white)),
                TextFormField(
                  initialValue: '...',
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade700),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade700),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSocialInformation() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Social Information',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            TextButton(
              onPressed: () {},
              child: const Text(
                'Subscription',
                style: TextStyle(color: Colors.blue),
              ),
            ),
            const SizedBox(width: 20),
            TextButton(
              onPressed: () {},
              child: const Text(
                'CTF Teams',
                style: TextStyle(color: Colors.blue),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        GridView(
          shrinkWrap: true,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 3,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
          ),
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('X Username', style: TextStyle(color: Colors.white)),
                TextFormField(
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade700),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade700),
                    ),
                  ),
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Github Username', style: TextStyle(color: Colors.white)),
                TextFormField(
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade700),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade700),
                    ),
                  ),
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('LinkedIn Username', style: TextStyle(color: Colors.white)),
                TextFormField(
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade700),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade700),
                    ),
                  ),
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Instagram Username', style: TextStyle(color: Colors.white)),
                TextFormField(
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade700),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade700),
                    ),
                  ),
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Personal Website', style: TextStyle(color: Colors.white)),
                TextFormField(
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade700),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade700),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 40),
        ElevatedButton(
          onPressed: () {},
          child: const Text('Update Socials'),
        ),
        const SizedBox(height: 40),
        const Text(
          'Technical Ability',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        Column(
          children: [
            ListTile(
              title: const Text('Novice', style: TextStyle(color: Colors.white)),
              subtitle: const Text(
                "I'm new to cyber security: I'm learning core concepts and",
                style: TextStyle(color: Colors.grey),
              ),
              leading: Radio(value: 0, groupValue: 0, onChanged: (value) {}),
            ),
            ListTile(
              title: const Text('Apprentice', style: TextStyle(color: Colors.white)),
              subtitle: const Text(
                "I run standard tools using tutorials to conduct basic scans",
                style: TextStyle(color: Colors.grey),
              ),
              leading: Radio(value: 1, groupValue: 0, onChanged: (value) {}),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTechnicalAbility() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Technical Ability',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            TextButton(
              onPressed: () {},
              child: const Text(
                'Subscription',
                style: TextStyle(color: Colors.blue),
              ),
            ),
            const SizedBox(width: 20),
            TextButton(
              onPressed: () {},
              child: const Text(
                'CTF Teams',
                style: TextStyle(color: Colors.blue),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Column(
          children: [
            _buildAbilityOption(
              title: 'Novice',
              description: "I'm new to cyber security: I'm learning core concepts and basic security hygiene",
              value: 0,
              groupValue: 0,
            ),
            _buildAbilityOption(
              title: 'Practitioner',
              description: "I use industry tools to assess vulnerabilities and analyze logs for common threats",
              value: 1,
              groupValue: 0,
            ),
            _buildAbilityOption(
              title: 'Apprentice',
              description: "I run standard tools using tutorials to conduct basic scans and defenses",
              value: 2,
              groupValue: 0,
            ),
            _buildAbilityOption(
              title: 'Expert',
              description: "I develop tools and exploits, reverse-engineer binaries, and spot new vulnerabilities",
              value: 3,
              groupValue: 0,
            ),
          ],
        ),
        const SizedBox(height: 40),
        const Text(
          'Discord Token',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        const Text(
          'Your discord token is: a3e23a48f8ddf33c85bc56d1',
          style: TextStyle(color: Colors.white),
        ),
        const SizedBox(height: 10),
        const Text(
          'A. Don\'t share your token with anyone or post it in a public discord channel.',
          style: TextStyle(color: Colors.grey),
        ),
        const SizedBox(height: 40),
        const Text(
          'Delete your account',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildAbilityOption({required String title, required String description, required int value, required int groupValue}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade700),
        borderRadius: BorderRadius.circular(5),
      ),
      child: ListTile(
        title: Text(title, style: const TextStyle(color: Colors.white)),
        subtitle: Text(description, style: const TextStyle(color: Colors.grey)),
        leading: Radio(value: value, groupValue: groupValue, onChanged: (value) {}),
      ),
    );
  }

  Widget _buildDeleteAccount() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Account Details',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            TextButton(
              onPressed: () {},
              child: const Text(
                'Subscription',
                style: TextStyle(color: Colors.blue),
              ),
            ),
            const SizedBox(width: 20),
            TextButton(
              onPressed: () {},
              child: const Text(
                'CTF Teams',
                style: TextStyle(color: Colors.blue),
              ),
            ),
          ],
        ),
        const Divider(color: Colors.grey),
        const SizedBox(height: 20),
        const Text(
          'Discord Token',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        const Text(
          'Your discord token is: a3e23a48f8df33c85bc56d1',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        const Text(
          'Don\'t share your token with anyone or post it in a public discord channel.',
          style: TextStyle(color: Colors.grey),
        ),
        const SizedBox(height: 40),
        const Divider(color: Colors.grey),
        const SizedBox(height: 20),
        const Text(
          'Delete your account',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        const Text(
          'If you delete your account you will lose definitive access to it with no way of recovery. Your personal data and progress will be erased and lost as well as any ongoing subscription.',
          style: TextStyle(color: Colors.grey),
        ),
        const SizedBox(height: 20),
        const Divider(color: Colors.grey),
        const SizedBox(height: 20),
        const Text(
          'Delete My Account:',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
          ),
          child: const Text('Delete Account'),
        ),
      ],
    );
  }
}