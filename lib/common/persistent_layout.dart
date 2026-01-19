import 'package:flutter/material.dart';
import 'package:project_tracker/authentication/views/signup/sign_up_view.dart';
import 'package:project_tracker/pages/badges_page.dart';
import 'package:project_tracker/pages/leaderboard_page.dart';
import 'package:project_tracker/authentication/views/login/log_in_view.dart';
import 'package:project_tracker/pages/projects_page.dart';
import 'package:project_tracker/pages/terms_and_conditions_page.dart';
import 'package:project_tracker/pages/welcome_page.dart';
import '../authentication/views/reset_password/reset_password_view.dart';
import '../header/header.dart';

class PersistentLayout extends StatefulWidget {
  final VoidCallback? onThemeToggle;
  final bool isDarkMode;

  const PersistentLayout({super.key, this.onThemeToggle, this.isDarkMode = false});

  @override
  State<PersistentLayout> createState() => _PersistentLayoutState();
}

class _PersistentLayoutState extends State<PersistentLayout> {
  String _currentPage = 'signup';
  late Widget _currentContent;

  @override
  void initState() {
    super.initState();
    _currentContent = _getPageContent(_currentPage);
  }

  void _updateCurrentPage(String page) {
    setState(() {
      _currentPage = page;
      _currentContent = _getPageContent(page);
    });
  }

  Widget _getPageContent(String page) {
    switch (page) {
      case 'dashboard':
        return const WelcomePage();
      case 'projects':
        return const ProjectsPage();
      case 'leaderboard':
        return const LeaderboardPage();
      case 'badges':
        return const BadgesPage();
      case 'contact':
        return const TermsAndConditionsPage();
      case 'signup':
        return SignUpView(onPageChange: _updateCurrentPage);
      case 'login':
        return LogInView(onPageChange: _updateCurrentPage);
      case 'resetPassword':
        return ResetPasswordView(onPageChange: _updateCurrentPage);
      default:
        return const WelcomePage();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Header(
        currentPage: _currentPage,
        onPageChange: _updateCurrentPage,
        isDarkMode: widget.isDarkMode,
        onThemeToggle: widget.onThemeToggle ?? () {},
      ),
      body: _currentContent,
    );
  }
}
