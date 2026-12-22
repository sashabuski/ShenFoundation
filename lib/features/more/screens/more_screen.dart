
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../auth/screens/login_screen.dart';
import '../../progress/screens/progress_screen.dart';

class MoreScreen extends StatefulWidget {
  const MoreScreen({super.key});

  @override
  State<MoreScreen> createState() => _MoreScreenState();
}

class _MoreScreenState extends State<MoreScreen> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  static const Color forest = Color(0xFF303E20);
  static const Color lightGreen = Color(0xFFA3C87E);
  static const Color ivory = Color(0xFFF5F2E9);
  static const Color sageMist = Color(0xFFE5F7CC);
  static const Color forestInk = Color(0xFF121F05);
  static const Color moss = Color(0xFF546342);
  static const Color warmStone = Color(0xFFE5E2DA);
  static const Color warmPaper = Color(0xFFFEFCF8);
  static const Color errorRed = Color(0xFFBA1A1A);

  bool _remindersEnabled = true;

  final Map<String, bool> _individualReminders = {
    'Sunrise': true,
    'Midday': true,
    'Afternoon': true,
    'Sunset': false,
  };

  final Map<String, String> _reminderTimes = {
    'Sunrise': '06:45',
    'Midday': '12:15',
    'Afternoon': '15:30',
    'Sunset': '18:15',
  };

  User? get _user => FirebaseAuth.instance.currentUser;

@override
Widget build(BuildContext context) {
  return Stack(
    children: [
      Positioned.fill(
        child: Image.asset(
          'assets/images/bgmore.png',
          fit: BoxFit.cover,
        ),
      ),
      SafeArea(
        bottom: false,
        child: Stack(
          children: [
            Positioned.fill(
              child: CustomScrollView(
                controller: _scrollController,
                physics: const BouncingScrollPhysics(),
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(20, 88, 20, 30),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate([
                        const SizedBox(height: 9.5),
                        _buildProfileCard(),
                        const SizedBox(height: 22),
                        _buildSectionTitle('Settings'),
                        const SizedBox(height: 10),
                        _buildSettingsCard(),
                        const SizedBox(height: 22),
                        _buildSectionTitle('About'),
                        const SizedBox(height: 10),
                        _buildAboutCard(),
                        const SizedBox(height: 22),
                        _buildLogoutButton(),
                        const SizedBox(height: 12),
                        _buildDeleteAccountButton(),
                      ]),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 12,
              left: 20,
              right: 20,
              child: AnimatedBuilder(
                animation: _scrollController,
                builder: (context, child) => _buildHeader(),
              ),
            ),
          ],
        ),
      ),
    ],
  );
}

// HEADER

Widget _buildHeader() {
  final scrollOffset = _scrollController.hasClients
      ? _scrollController.offset
      : 0.0;

  double opacityFor(double fadeDistance) {
    return (1.0 - scrollOffset / fadeDistance).clamp(0.0, 1.0);
  }

  Widget fadingElement(double fadeDistance, Widget child) {
    return Opacity(
      opacity: opacityFor(fadeDistance),
      child: child,
    );
  }

  return Row(
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      fadingElement(
        20,
        Container(
          width: 48,
          height: 48,
          decoration: const BoxDecoration(
            color: Color.fromARGB(0, 229, 247, 204),
          ),
          child: Image.asset(
            'assets/images/dash_logo.png',
            fit: BoxFit.contain,
          ),
        ),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            fadingElement(
              65,
              const Text(
                '4TIMES4HEALTH',
                style: TextStyle(
                  fontFamily: 'Montserrat',
                  fontSize: 10,
                  letterSpacing: 1.15,
                  fontWeight: FontWeight.w600,
                  color: moss,
                ),
              ),
            ),
            const SizedBox(height: 3),
            fadingElement(
              28,
              const Text(
                'More',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontFamily: 'AdobeSong',
                  fontSize: 27,
                  height: 1.08,
                  fontWeight: FontWeight.w700,
                  color: forestInk,
                ),
              ),
            ),
            const SizedBox(height: 5),
            fadingElement(
              10,
              const Row(
                children: [
                  Text(
                    'Your account and preferences.',
                    style: TextStyle(
                      fontFamily: 'Montserrat',
                      fontSize: 11,
                      color: moss,
                    ),
                  ),
                  SizedBox(width: 7),
                  Text('·', style: TextStyle(color: moss)),
                  SizedBox(width: 7),
                ],
              ),
            ),
          ],
        ),
      ),
    ],
  );
}

  // PROFILE

  Widget _buildProfileCard() {
    final user = _user;
    final name = user?.displayName?.trim().isNotEmpty == true
        ? user!.displayName!
        : 'Your Account';

    final email = user?.email ?? '';

    final initial = name.isNotEmpty ? name[0].toUpperCase() : 'S';

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Row(
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: sageMist,
              border: Border.all(
                color: lightGreen,
                width: 1,
              ),
            ),
            alignment: Alignment.center,
            child: Text(
              initial,
              style: const TextStyle(
                fontFamily: 'AdobeSong',
                fontSize: 23,
                fontWeight: FontWeight.w700,
                color: forest,
              ),
            ),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: 'Montserrat',
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: forestInk,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  email,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: 'Montserrat',
                    fontSize: 11,
                    color: moss,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          OutlinedButton.icon(
            onPressed: () {
              _openDestination(
                'Edit Profile',
                'Manage your personal information.',
              );
            },
            icon: const Icon(Icons.edit_outlined, size: 15),
            label: const Text('Edit'),
            style: OutlinedButton.styleFrom(
              foregroundColor: forest,
              backgroundColor: warmPaper,
              side: const BorderSide(color: warmStone),
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 9,
              ),
              textStyle: const TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 11,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // SECTION HEADING

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Text(
        title,
        style: const TextStyle(
          fontFamily: 'AdobeSong',
          fontSize: 21,
          fontWeight: FontWeight.w700,
          color: forestInk,
        ),
      ),
    );
  }

  // SETTINGS

  Widget _buildSettingsCard() {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: _cardDecoration(),
      child: Column(
        children: [
          _buildReminderHeader(),
          _buildIndividualReminders(),
          _buildDivider(),
          _buildMenuRow(
            icon: Icons.manage_accounts_outlined,
            title: 'Account Settings',
            subtitle: 'Password, email, and sync preferences',
            onTap: () {
              _openDestination(
                'Account Settings',
                'Manage your password, email, and account preferences.',
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildReminderHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(17, 16, 17, 15),
      child: Row(
        children: [
          const Icon(
            Icons.notifications_active_outlined,
            size: 22,
            color: moss,
          ),
          const SizedBox(width: 15),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Practice Reminders',
                  style: TextStyle(
                    fontFamily: 'Montserrat',
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: forestInk,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Gentle chimes before each daily session',
                  style: TextStyle(
                    fontFamily: 'Montserrat',
                    fontSize: 11,
                    color: moss,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: _remindersEnabled,
            onChanged: (value) {
              setState(() {
                _remindersEnabled = value;
              });
            },
            activeColor: ivory,
            activeTrackColor: forest,
            inactiveThumbColor: Colors.white,
            inactiveTrackColor: warmStone,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
        ],
      ),
    );
  }

  Widget _buildIndividualReminders() {
    final enabledCount = _individualReminders.values
        .where((enabled) => enabled)
        .length;

    return Container(
      color: warmPaper,
      padding: const EdgeInsets.fromLTRB(17, 13, 17, 15),
      child: Column(
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Individual Reminders',
                  style: TextStyle(
                    fontFamily: 'Montserrat',
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: moss,
                  ),
                ),
              ),
              Text(
                '$enabledCount daily',
                style: const TextStyle(
                  fontFamily: 'Montserrat',
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: moss,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 9,
            mainAxisSpacing: 9,
            childAspectRatio: 2.5,
            children: _individualReminders.keys.map((name) {
              return _buildReminderTile(name);
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildReminderTile(String name) {
    final enabled = _individualReminders[name] ?? false;
    final time = _reminderTimes[name] ?? '';

    return InkWell(
      onTap: !_remindersEnabled
          ? null
          : () {
              setState(() {
                _individualReminders[name] = !enabled;
              });
            },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 9,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: warmStone),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: TextStyle(
                      fontFamily: 'Montserrat',
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: _remindersEnabled ? forestInk : moss,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    time,
                    style: const TextStyle(
                      fontFamily: 'Montserrat',
                      fontSize: 11,
                      color: moss,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 11,
              height: 11,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: enabled && _remindersEnabled
                    ? lightGreen
                    : warmStone,
                border: Border.all(
                  color: enabled && _remindersEnabled
                      ? forest
                      : const Color(0xFF9A9B91),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ABOUT

  Widget _buildAboutCard() {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: _cardDecoration(),
      child: Column(
        children: [
          _buildMenuRow(
            icon: Icons.spa_outlined,
            title: 'About The Shen Foundation',
            subtitle: 'Our lineage, teachers, and mission',
            onTap: () {
              _openDestination(
                'About The Shen Foundation',
                'Learn about our lineage, teachers, and mission.',
              );
            },
          ),
          _buildDivider(),
          _buildMenuRow(
            icon: Icons.eco_outlined,
            title: 'The 4Times4Health Programme',
            subtitle: 'Four daily practices across 90 days',
            onTap: () {
              _openDestination(
                'The 4Times4Health Programme',
                'Discover the four daily practices across 90 days.',
              );
            },
          ),
          _buildDivider(),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 17,
              vertical: 16,
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.info_outline,
                  size: 21,
                  color: moss,
                ),
                const SizedBox(width: 15),
                const Expanded(
                  child: Text(
                    'App Version',
                    style: TextStyle(
                      fontFamily: 'Montserrat',
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: forestInk,
                    ),
                  ),
                ),
                Text(
                  'v1.4.2 (90)',
                  style: const TextStyle(
                    fontFamily: 'Montserrat',
                    fontSize: 11,
                    color: moss,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // REUSABLE MENU ROW

  Widget _buildMenuRow({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 17,
            vertical: 15,
          ),
          child: Row(
            children: [
              Icon(
                icon,
                size: 21,
                color: moss,
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontFamily: 'Montserrat',
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: forestInk,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontFamily: 'Montserrat',
                        fontSize: 11,
                        color: moss,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                size: 23,
                color: forest,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return const Divider(
      height: 1,
      thickness: 1,
      color: warmStone,
    );
  }

  // ACCOUNT ACTIONS

  Widget _buildLogoutButton() {
    return Container(
      decoration: _cardDecoration(),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: _confirmLogout,
          borderRadius: BorderRadius.circular(22),
          child: const Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 17,
              vertical: 16,
            ),
            child: Row(
              children: [
                Icon(
                  Icons.logout_rounded,
                  size: 21,
                  color: forest,
                ),
                SizedBox(width: 15),
                Expanded(
                  child: Text(
                    'Log Out',
                    style: TextStyle(
                      fontFamily: 'Montserrat',
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: forest,
                    ),
                  ),
                ),
                Icon(
                  Icons.chevron_right_rounded,
                  size: 23,
                  color: forest,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDeleteAccountButton() {
    return Container(
      decoration: BoxDecoration(
        color: warmPaper,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: warmStone),
      ),
      child: InkWell(
        onTap: _confirmDeleteAccount,
        borderRadius: BorderRadius.circular(22),
        child: const Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 17,
            vertical: 15,
          ),
          child: Row(
            children: [
              Icon(
                Icons.delete_forever_outlined,
                size: 21,
                color: errorRed,
              ),
              SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Delete Account',
                      style: TextStyle(
                        fontFamily: 'Montserrat',
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: errorRed,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Permanently remove your profile and practice history',
                      style: TextStyle(
                        fontFamily: 'Montserrat',
                        fontSize: 11,
                        color: moss,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // NAVIGATION

  void _openDestination(String title, String subtitle) {
    if (title == 'My Progress') {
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
          title: title,
          child: _ComingSoonContent(
            title: title,
            subtitle: subtitle,
          ),
        ),
      ),
    );
  }

  // LOGOUT

  Future<void> _confirmLogout() async {
    final shouldLogout = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: ivory,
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
            color: moss,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text(
              'Cancel',
              style: TextStyle(color: forest),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text(
              'Log Out',
              style: TextStyle(
                color: errorRed,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );

    if (shouldLogout != true || !mounted) return;

    try {
      await FirebaseAuth.instance.signOut();
      await GoogleSignIn.instance.signOut();

      if (!mounted) return;

      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(
          builder: (_) => const LoginScreen(),
        ),
        (route) => false,
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Unable to log out. Please try again.'),
        ),
      );

      debugPrint('Logout error: $e');
    }
  }

  // DELETE ACCOUNT

  Future<void> _confirmDeleteAccount() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: ivory,
        title: const Text(
          'Delete account?',
          style: TextStyle(
            fontFamily: 'AdobeSong',
            fontWeight: FontWeight.w700,
            color: errorRed,
          ),
        ),
        content: const Text(
          'Account deletion is permanent and may remove your profile and practice history. Please contact support to arrange deletion.',
          style: TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 13,
            color: moss,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text(
              'Cancel',
              style: TextStyle(color: forest),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text(
              'Understood',
              style: TextStyle(
                color: errorRed,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please contact support to request account deletion.'),
        ),
      );
    }
  }

  // CARD STYLE

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(23),
      border: Border.all(color: warmStone),
      boxShadow: [
        BoxShadow(
          color: forest.withOpacity(0.035),
          blurRadius: 14,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }
}

// DESTINATION PAGE

class _MoreDestinationPage extends StatelessWidget {
  final String title;
  final Widget child;

  const _MoreDestinationPage({
    required this.title,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F2E9),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F2E9),
        foregroundColor: const Color(0xFF303E20),
        elevation: 0,
        centerTitle: true,
        title: Text(
          title,
          style: const TextStyle(
            fontFamily: 'AdobeSong',
            fontSize: 24,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: child,
    );
  }
}

// PLACEHOLDER DESTINATION CONTENT

class _ComingSoonContent extends StatelessWidget {
  final String title;
  final String subtitle;

  const _ComingSoonContent({
    required this.title,
    required this.subtitle,
  });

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
              color: Color(0xFF5F7727),
              size: 42,
            ),
            const SizedBox(height: 16),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: 'AdobeSong',
                fontSize: 28,
                fontWeight: FontWeight.w700,
                color: Color(0xFF303E20),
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
                color: Color(0xFF546342),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
