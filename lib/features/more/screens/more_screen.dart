
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../auth/screens/login_screen.dart';
import '../../progress/screens/progress_screen.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  static const Color forest = Color(0xFF102D19);
  static const Color green = Color(0xFF5F7727);
  static const Color cream = Color(0xFFFFF8EC);
  static const Color muted = Color(0xFF626957);
  static const Color divider = Color(0xFFEDE6D9);

  static const List<_MoreMenuItem> _items = [
    _MoreMenuItem(
      title: 'Account Details',
      icon: Icons.person_outline_rounded,
      destination: 'Account Details',
      subtitle: 'Manage your personal information and account.',
    ),
    _MoreMenuItem(
      title: 'My Progress',
      icon: Icons.bar_chart_rounded,
      destination: 'My Progress',
      subtitle: 'Review your practice history and consistency.',
    ),
    _MoreMenuItem(
      title: 'Reminders',
      icon: Icons.notifications_none_rounded,
      destination: 'Reminders',
      subtitle: 'Manage reminders for your daily practices.',
    ),
    _MoreMenuItem(
      title: 'App Settings',
      icon: Icons.settings_outlined,
      destination: 'App Settings',
      subtitle: 'Customise your app experience.',
    ),
    _MoreMenuItem(
      title: 'About Us',
      icon: Icons.access_time_rounded,
      destination: 'About Us',
      subtitle: 'Learn more about The Shen Foundation.',
    ),
    _MoreMenuItem(
      title: 'Help & Support',
      icon: Icons.support_outlined,
      destination: 'Help & Support',
      subtitle: 'Find answers and get help with the app.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 30),
              sliver: SliverList(
                delegate: SliverChildListDelegate(
                  [
                    const Text(
                      'More',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'AdobeSong',
                        fontSize: 35,
                        height: 1.1,
                        fontWeight: FontWeight.w700,
                        color: forest,
                      ),
                    ),

                    const SizedBox(height: 25),

                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFFCF5),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: forest.withOpacity(0.055),
                            blurRadius: 18,
                            offset: const Offset(0, 6),
                          ),
                        ],
                        border: Border.all(
                          color: Colors.white.withOpacity(0.9),
                        ),
                      ),
                      child: Column(
                        children: [
                          for (int i = 0; i < _items.length; i++) ...[
                            _buildMenuRow(context, _items[i]),
                            if (i != _items.length - 1)
                              const Padding(
                                padding: EdgeInsets.only(left: 57),
                                child: Divider(
                                  height: 1,
                                  thickness: 1,
                                  color: divider,
                                ),
                              ),
                          ],

                          const Padding(
                            padding: EdgeInsets.only(left: 57),
                            child: Divider(
                              height: 1,
                              thickness: 1,
                              color: divider,
                            ),
                          ),

                          _buildLogoutRow(context),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuRow(BuildContext context, _MoreMenuItem item) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => _openDestination(context, item),
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 17,
            vertical: 16,
          ),
          child: Row(
            children: [
              Icon(
                item.icon,
                size: 25,
                color: forest,
              ),
              const SizedBox(width: 18),
              Expanded(
                child: Text(
                  item.title,
                  style: const TextStyle(
                    fontFamily: 'Montserrat',
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: forest,
                  ),
                ),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                size: 25,
                color: forest,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLogoutRow(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => _confirmLogout(context),
        borderRadius: BorderRadius.circular(14),
        child: const Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 17,
            vertical: 16,
          ),
          child: Row(
            children: [
              Icon(
                Icons.logout_rounded,
                size: 25,
                color: Color(0xFFAD3D3D),
              ),
              SizedBox(width: 18),
              Text(
                'Log Out',
                style: TextStyle(
                  fontFamily: 'Montserrat',
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFFAD3D3D),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openDestination(BuildContext context, _MoreMenuItem item) {
    if (item.destination == 'My Progress') {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => const _MoreDestinationPage(
            title: 'My Progress',
            child: ProgressScreen(),
          ),
        ),
      );
      return;
    }

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => _MoreDestinationPage(
          title: item.destination,
          child: _ComingSoonContent(
            title: item.destination,
            subtitle: item.subtitle,
          ),
        ),
      ),
    );
  }

  Future<void> _confirmLogout(BuildContext context) async {
    final shouldLogout = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: cream,
        title: const Text(
          'Log out?',
          style: TextStyle(
            fontFamily: 'AdobeSong',
            fontWeight: FontWeight.w700,
            color: forest,
          ),
        ),
        content: const Text(
          'Are you sure you want to log out of your account?',
          style: TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 13,
            color: muted,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text(
              'Cancel',
              style: TextStyle(
                fontFamily: 'Montserrat',
                color: forest,
              ),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text(
              'Log Out',
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontWeight: FontWeight.w700,
                color: Color(0xFFAD3D3D),
              ),
            ),
          ),
        ],
      ),
    );

    if (shouldLogout != true || !context.mounted) return;

    try {
      // Sign out of Firebase.
      await FirebaseAuth.instance.signOut();

      // Sign out of Google.
      await GoogleSignIn.instance.signOut();

      if (!context.mounted) return;

      // Return to login and clear navigation history.
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(
          builder: (_) => const LoginScreen(),
        ),
        (route) => false,
      );
    } catch (e) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Unable to log out. Please try again.',
            style: TextStyle(fontFamily: 'Montserrat'),
          ),
        ),
      );

      debugPrint('Logout error: $e');
    }
  }
}

class _MoreMenuItem {
  final String title;
  final IconData icon;
  final String destination;
  final String subtitle;

  const _MoreMenuItem({
    required this.title,
    required this.icon,
    required this.destination,
    required this.subtitle,
  });
}

class _MoreDestinationPage extends StatelessWidget {
  final String title;
  final Widget child;

  const _MoreDestinationPage({
    required this.title,
    required this.child,
  });

  static const Color forest = Color(0xFF102D19);
  static const Color cream = Color(0xFFFFF8EC);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      appBar: AppBar(
        backgroundColor: cream,
        foregroundColor: forest,
        elevation: 0,
        centerTitle: true,
        title: Text(
          title,
          style: const TextStyle(
            fontFamily: 'AdobeSong',
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: forest,
          ),
        ),
      ),
      body: child,
    );
  }
}

class _ComingSoonContent extends StatelessWidget {
  final String title;
  final String subtitle;

  const _ComingSoonContent({
    required this.title,
    required this.subtitle,
  });

  static const Color forest = Color(0xFF102D19);
  static const Color green = Color(0xFF5F7727);
  static const Color muted = Color(0xFF626957);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.spa_outlined,
              color: green,
              size: 42,
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(
                fontFamily: 'AdobeSong',
                fontSize: 28,
                fontWeight: FontWeight.w700,
                color: forest,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 12,
                height: 1.5,
                color: muted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
