// lib/common/header.dart
import 'package:flutter/material.dart';
import '../authentication/auth_view_model.dart';
import '../common/custom_button.dart';
import '../themes/theme.dart';
import 'custom_nav_item.dart';

class Header extends StatelessWidget implements PreferredSizeWidget {
  final String currentPage;
  final Function(String)? onPageChange;
  final bool isDarkMode;
  final VoidCallback onThemeToggle;

  const Header({
    super.key,
    this.currentPage = '',
    this.onPageChange,
    required this.isDarkMode,
    required this.onThemeToggle,
  });

  @override
  Size get preferredSize => const Size.fromHeight(250);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final golden = AppColors.golden;
    final nightBlue = AppColors.nightBlue;

    return AnimatedBuilder(
      animation: AuthViewModel.instance,
      builder: (context, _) {
        final auth = AuthViewModel.instance;

        return Container(
          decoration: BoxDecoration(
            color: theme.primaryColor,
            border: const Border(bottom: BorderSide(color: Colors.white24, width: 1)),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Logo
              Text(
                'DevClash',
                style: theme.textTheme.displayLarge?.copyWith(color: AppColors.white),
              ),

              const SizedBox(width: 40),

              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      CustomNavItem(
                        icon: Icons.space_dashboard_outlined,
                        title: 'Dashboard',
                        isActive: currentPage == 'dashboard',
                        activeColor: golden,
                        onTap: () => onPageChange?.call('dashboard'),
                      ),
                      const SizedBox(width: 32),
                      CustomNavItem(
                        icon: Icons.outlined_flag,
                        title: 'Projects',
                        isActive: currentPage == 'projects',
                        activeColor: golden,
                        onTap: () => onPageChange?.call('projects'),
                      ),
                      const SizedBox(width: 32),
                      CustomNavItem(
                        icon: Icons.leaderboard_outlined,
                        title: 'Leaderboard',
                        isActive: currentPage == 'leaderboard',
                        activeColor: golden,
                        onTap: () => onPageChange?.call('leaderboard'),
                      ),
                      const SizedBox(width: 32),
                      CustomNavItem(
                        icon: Icons.emoji_events_outlined,
                        title: 'Badges',
                        isActive: currentPage == 'badges',
                        activeColor: golden,
                        onTap: () => onPageChange?.call('badges'),
                      ),
                      const SizedBox(width: 32),
                      CustomNavItem(
                        icon: Icons.support_agent_outlined,
                        title: 'Contact us',
                        isActive: currentPage == 'contact',
                        activeColor: golden,
                        onTap: () => onPageChange?.call('contact'),
                      ),
                    ],
                  ),
                ),
              ),

              // Theme switch
              IconButton(
                icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode, color: Colors.white),
                onPressed: onThemeToggle,
                tooltip: isDarkMode ? 'Switch to light mode' : 'Switch to dark mode',
              ),

              const SizedBox(width: 16),

              auth.isLoggedIn ? _buildUserSection(auth, golden) : _buildGuestButtons(golden, nightBlue),
            ],
          ),
        );
      },
    );
  }

  Widget _buildUserSection(auth, Color golden) {
    return Row(
      children: [
        IconButton(
          icon: const Icon(Icons.notifications_none, color: Colors.white),
          onPressed: () {},
        ),
        const SizedBox(width: 16),
        PopupMenuButton<String>(
          onSelected: (value) {
            if (value == 'logout') auth.logout();
          },
          itemBuilder: (context) => [
            const PopupMenuItem(value: 'logout', child: Text("Log Out")),
          ],
          child: CircleAvatar(
            backgroundImage: auth.user?.avatar != null ? NetworkImage(auth.user!.avatar!) : null,
            backgroundColor: golden,
            child: auth.user?.avatar == null ? const Icon(Icons.person, color: Colors.white) : null,
          ),
        ),
      ],
    );
  }

  Widget _buildGuestButtons(Color golden, Color nightBlue) {
    return Row(
      children: [
        CustomButton(
          buttonWidth: 100,
          buttonHeight: 40,
          text: "Log In",
          textStyle: const TextStyle(fontWeight: FontWeight.bold),
          onPressed: () => onPageChange?.call("login"),
          backgroundColor: Colors.transparent,
          hoverBackgroundColor: golden,
          textColor: Colors.white,
          hoverTextColor: nightBlue,
          borderColor: golden,
        ),
        const SizedBox(width: 24),
        CustomButton(
          buttonWidth: 150,
          buttonHeight: 40,
          textStyle: const TextStyle(fontWeight: FontWeight.bold),
          text: "Join for FREE",
          onPressed: () => onPageChange?.call("signup"),
          backgroundColor: golden,
          hoverBackgroundColor: golden.withOpacity(0.6),
          textColor: nightBlue,
          hoverTextColor: Colors.white,
          borderColor: golden,
        ),
      ],
    );
  }
}
