
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math' as math;
import '../../practice/screens/practice_screen.dart';
import '../../progress/screens/progress_screen.dart';
import '../../journey/screens/journey_screen.dart';
import '../../more/screens/more_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  static const Color forest = Color(0xFF102D19);
  static const Color olive = Color(0xFF303E20);
  static const Color green = Color(0xff5f7727);
  static const Color lime = Color(0xFFA3C77D);
  static const Color cream = Color(0xFFFFF8EC);
  static const Color muted = Color(0xFF626957);

  int _selectedIndex = 0;

  final List<bool> _completedPractices = [
    true,
    true,
    true,
    false,
  ];

  final List<Map<String, dynamic>> _practices = [
    {
      'name': 'Morning',
      'icon': Icons.wb_sunny_outlined,
      'color': const Color(0xFFD58B19),
    },
    {
      'name': 'Midday',
      'icon': Icons.wb_sunny_outlined,
      'color': forest,
    },
    {
      'name': 'Afternoon',
      'icon': Icons.air,
      'color': forest,
    },
    {
      'name': 'Evening',
      'icon': Icons.nightlight_outlined,
      'color': forest,
    },
  ];

  int get _completedCount =>
      _completedPractices.where((completed) => completed).length;

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: const TextStyle(fontFamily: 'Montserrat'),
        ),
        behavior: SnackBarBehavior.floating,
        backgroundColor: forest,
      ),
    );
  }

  void _togglePractice(int index) {
    setState(() {
      _completedPractices[index] = !_completedPractices[index];
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: cream,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: cream,
        body: IndexedStack(
          index: _selectedIndex,
          children: [
            _buildHome(),
            const PracticeScreen(),
            const ProgressScreen(),
            const JourneyScreen(),
            const MoreScreen(),
          ],
        ),
        bottomNavigationBar: _buildBottomNavigation(),
      ),
    );
  }

  // HOME DASHBOARD

  Widget _buildHome() {
    return SafeArea(
      bottom: false,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Full dashboard background
          Image.asset(
            'assets/images/dashboard_background.png',
            fit: BoxFit.cover,
            alignment: const Alignment(0, -0.08),
          ),

          // Dashboard content
          Column(
            children: [
              Expanded(
                flex: 46,
                child: LayoutBuilder(
                  builder: (context, headerConstraints) {
                    final height = headerConstraints.maxHeight;

                    return Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Positioned(
                          top: height * 0.04,
                          left: 15.5,
                          right: 28,
                          child: _buildGreeting(),
                        ),
                        Positioned(
                          left: 24,
                          right: 24,
                          bottom: -10,
                          child: _buildNextPracticeCard(),
                        ),
                      ],
                    );
                  },
                ),
              ),
             Expanded(
  flex: 26,
  child: Padding(
    padding: const EdgeInsets.fromLTRB(
      24, 20, 24, 0,
    ),
    child: Center(
      child: _buildProgressSection(),
    ),
  ),
),
              Expanded(
  flex: 28,
  child: Padding(
    padding: const EdgeInsets.fromLTRB(
      24, 0, 24, 12,
    ),
    child: Transform.translate(
      offset: const Offset(0, -15),
      child: Center(
        child: _buildFourPractices(),
      ),
    ),
  ),
),
            ],
          ),
        ],
      ),
    );
  }

  // GREETING

Widget _buildGreeting() {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      Transform.translate(
        offset: const Offset(0, -8),
        child: Image.asset(
          'assets/images/dash_logo.png',
          width: 48,
          height: 48,
          fit: BoxFit.contain,
        ),
      ),
      const SizedBox(width: 5),

      const Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Good Morning,',
              maxLines: 1,
              overflow: TextOverflow.visible,
              style: TextStyle(
                fontFamily: 'AdobeSong',
                fontSize: 30,
                height: 1.12,
                fontWeight: FontWeight.w600,
                color: forest,
              ),
            ),
            Text(
              'Sasha',
              style: TextStyle(
                fontFamily: 'AdobeSong',
                fontSize: 42,
                height: 1.03,
                fontWeight: FontWeight.w700,
                color: forest,
              ),
            ),
          ],
        ),
      ),

      const SizedBox(width: 7),

      // Profile photo. Add your image at:
      // assets/images/profile_photo.png
      Container(
        width: 48,
        height: 48,
        padding: const EdgeInsets.all(2.5),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: cream,
          border: Border.all(
            color: Colors.white.withOpacity(0.95),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: olive.withOpacity(0.16),
              blurRadius: 7,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: ClipOval(
          child: Image.asset(
            'assets/images/profile_photo.png',
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: const Color(0xFFE5E8D8),
                alignment: Alignment.center,
                child: const Icon(
                  Icons.person_rounded,
                  color: forest,
                  size: 29,
                ),
              );
            },
          ),
        ),
      ),

      const SizedBox(width: 9),

      GestureDetector(
        onTap: () => _showMessage(
          'You have no new notifications.',
        ),
        child: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              const Icon(
                Icons.notifications_none_rounded,
                color: forest,
                size: 34,
              ),
              Positioned(
                top: 0,
                right: -1,
                child: Container(
                  width: 12,
                  height: 12,
                  decoration: const BoxDecoration(
                    color: green,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ],
  );
}

  // NEXT PRACTICE CARD
Widget _buildNextPracticeCard() {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
    decoration: BoxDecoration(
      color: cream,
      borderRadius: BorderRadius.circular(26),
      boxShadow: [
        BoxShadow(
          color: olive.withOpacity(0.10),
          blurRadius: 20,
          offset: const Offset(0, 9),
        ),
      ],
      image: const DecorationImage(
        image: AssetImage(
          'assets/images/morning_practice_bg.png',
        ),
        fit: BoxFit.cover,
        alignment: Alignment.center,
      ),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'YOUR NEXT PRACTICE',
          style: TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 13,
            letterSpacing: 1.1,
            fontWeight: FontWeight.w700,
            color: forest,
          ),
        ),
        const SizedBox(height: 5),

        const Text(
          'Morning Practice',
          style: TextStyle(
            fontFamily: 'AdobeSong',
            fontSize: 31,
            height: 1.12,
            fontWeight: FontWeight.w700,
            color: forest,
          ),
        ),
        const SizedBox(height: 5),

        SizedBox(
  width: 250,
  child: const Text(
    'A gentle Qigong routine to awaken your '
    'energy and balance your mind.',
    style: TextStyle(
      fontFamily: 'Montserrat',
      fontSize: 13,
      height: 1.4,
      color: muted,
    ),
  ),
),
        const SizedBox(height: 11),

        const Wrap(
          spacing: 14,
          runSpacing: 6,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            _PracticeDetail(
              icon: Icons.access_time,
              label: '10 minutes',
            ),
            _PracticeDetail(
              icon: Icons.smart_display_outlined,
              label: 'Guided session',
            ),
          ],
        ),
        const SizedBox(height: 13),

        SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton(
            onPressed: () {
              _showMessage(
                'Practice session coming soon.',
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: green,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(35),
              ),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.play_arrow_rounded,
                  size: 27,
                ),
                SizedBox(width: 9),
                Text(
                  'Begin Practice',
                  style: TextStyle(
                    fontFamily: 'Montserrat',
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}
  // PROGRESS SECTION

  Widget _buildProgressSection() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final circleSize = (constraints.maxHeight * 0.88).clamp(
          118.0,
          198.0,
        );

        return SizedBox(
          height: circleSize,
          child: Row(
            children: [
              Expanded(
                flex: 5,
                child: AspectRatio(
                  aspectRatio: 1,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: cream,
                      boxShadow: [
                        BoxShadow(
                          color: olive.withOpacity(0.09),
                          blurRadius: 18,
                          offset: const Offset(0, 7),
                        ),
                      ],
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // ANIMATED CIRCULAR PROGRESS
                        SizedBox.expand(
                          child: TweenAnimationBuilder<double>(
                            tween: Tween<double>(
                              begin: 0.0,
                              end: _completedCount / 4.0,
                            ),
                            duration: const Duration(
                              milliseconds: 900,
                            ),
                            curve: Curves.easeInOutCubic,
                            builder: (context, value, child) {
                              return CustomPaint(
                                painter: GradientCircularProgressPainter(
                                  progress: value,
                                ),
                              );
                            },
                          ),
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '$_completedCount of 4',
                              style: const TextStyle(
                                fontFamily: 'AdobeSong',
                                fontSize: 31,
                                 letterSpacing: -0.5,
                                fontWeight: FontWeight.w700,
                                color: forest,
                              ),
                            ),
                            const Text(
                              'practices',
                              style: TextStyle(
                               fontFamily: 'Montserrat',
                                letterSpacing: -0.5,
                                fontSize: 15,
                                
                                color: forest,
                                 fontWeight: FontWeight.w600,
                              ),
                            ),
                            const Text(
                              'complete',
                              style: TextStyle(
                                fontFamily: 'Montserrat',
                                 fontWeight: FontWeight.w600,
                                 letterSpacing: -0.5,
                                fontSize: 15,
                                color: forest,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 13),
              Container(
                width: 1,
                height: circleSize * 0.72,
                color: olive.withOpacity(0.13),
              ),
              const SizedBox(width: 13),
              Expanded(
                flex: 6,
                child: _buildJourneyProgress(),
              ),
            ],
          ),
        );
      },
    );
  }

  // 100-DAY JOURNEY PROGRESS

  Widget _buildJourneyProgress() {
    const int currentDay = 37;
    const double progress = currentDay / 100;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Image.asset(
              'assets/images/sprout.png',
              width: 34,
              height: 34,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 7),
            const Flexible(
              child: Text(
                'Day 37 of 100',
                maxLines: 2,
                style: TextStyle(
                  fontFamily: 'AdobeSong',
                  fontSize: 22,
                  height: 1.08,
                  fontWeight: FontWeight.w700,
                  color: forest,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 7),
              const Center(
        child: Text(
          'Your 100-day journey',
          style: TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: muted,
          ),
        ),
      ),
        const SizedBox(height: 15),
        Row(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Container(
                 height: 9,
                 width: double.infinity,
                 decoration: const BoxDecoration(
                   color: Color(0xFFECE5D5),
                   borderRadius: BorderRadius.all(
                     Radius.circular(20),
                   ),
                 ),
                 child: Align(
                   alignment: Alignment.centerLeft,
                   child: FractionallySizedBox(
                     widthFactor: progress.clamp(0.0, 1.0),
                     child: Container(
                       height: 9,
                       decoration: const BoxDecoration(
                         borderRadius: BorderRadius.all(
                           Radius.circular(20),
                         ),
                         gradient: LinearGradient(
                           begin: Alignment.centerLeft,
                           end: Alignment.centerRight,
                           colors: [
                             Color(0xFFB9D85B),
                             Color(0xFF82A83D),
                           ],
                         ),
                       ),
                     ),
                   ),
                 ),
               ),
              ),
            ),
            const SizedBox(width: 8),
            const Text(
              '37%',
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: forest,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // FOUR TIMES FOR HEALTH

  Widget _buildFourPractices() {
  // The Morning practice is highlighted as the next exercise,
  // matching the supplied design reference.
  const int nextPracticeIndex = 0;

  return Container(
    width: double.infinity,
    padding: const EdgeInsets.fromLTRB(8, 14, 8, 8),
    decoration: BoxDecoration(
      color: cream.withOpacity(0.9),
      borderRadius: BorderRadius.circular(24),
      border: Border.all(
        color: Colors.white.withOpacity(0.9),
        width: 1,
      ),
      boxShadow: [
        BoxShadow(
          color: olive.withOpacity(0.07),
          blurRadius: 18,
          offset: const Offset(0, 6),
        ),
      ],
    ),
    child: Row(
      children: List.generate(4, (index) {
        final practice = _practices[index];
        final completed = _completedPractices[index];
        final isNext = index == nextPracticeIndex;

        return Expanded(
          child: GestureDetector(
            onTap: () => _togglePractice(index),
            behavior: HitTestBehavior.opaque,
            child: Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.topCenter,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  width: double.infinity,
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  padding: const EdgeInsets.fromLTRB(2, 8, 2, 4),
                  decoration: BoxDecoration(
                    color: isNext
                        ? const Color(0xFFF0F3CE)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(19),
                    border: isNext
                        ? Border.all(
                            color: const Color(0xFFB5CB54),
                            width: 1.5,
                          )
                        : Border.all(
                            color: Colors.transparent,
                            width: 1.5,
                          ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        practice['icon'] as IconData,
                        color: practice['color'] as Color,
                        size: 35,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        practice['name'] as String,
                        style: TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize: 11,
                          fontWeight:
                              isNext ? FontWeight.w700 : FontWeight.w500,
                          color: isNext ? forest : muted,
                        ),
                      ),
                      const SizedBox(height: 7),
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: completed ? green : Colors.transparent,
                          border: Border.all(
                            color: completed
                                ? green
                                : const Color(0xFFB6B39F),
                            width: 2.5,
                          ),
                        ),
                        child: completed
                            ? const Icon(
                                Icons.check,
                                color: Colors.white,
                                size: 21,
                              )
                            : null,
                      ),
                    ],
                  ),
                ),

                if (isNext)
                  Positioned(
                    top: -11,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 13,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF597C16),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: olive.withOpacity(0.15),
                            blurRadius: 5,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: const Text(
                        'Next',
                        style: TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      }),
    ),
  );
}

  // BOTTOM NAVIGATION

  Widget _buildBottomNavigation() {
    final items = [
      (Icons.home_rounded, 'Home'),
      (Icons.spa_outlined, 'Practice'),
      (Icons.bar_chart_rounded, 'Progress'),
      (Icons.landscape_outlined, 'Journey'),
      (Icons.more_horiz_rounded, 'More'),
    ];

    return Container(
      decoration: BoxDecoration(
        color: cream,
        boxShadow: [
          BoxShadow(
            color: olive.withOpacity(0.06),
            blurRadius: 15,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 7, 8, 5),
          child: Row(
            children: List.generate(items.length, (index) {
              final selected = _selectedIndex == index;
              final item = items[index];

              return Expanded(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedIndex = index;
                    });
                  },
                  behavior: HitTestBehavior.opaque,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        item.$1,
                        size: 27,
                        color: selected ? green : forest,
                      ),
                      const SizedBox(height: 3),
                      Text(
                        item.$2,
                        style: TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize: 10,
                          fontWeight: selected
                              ? FontWeight.w700
                              : FontWeight.w500,
                          color: selected ? green : forest,
                        ),
                      ),
                      const SizedBox(height: 6),
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: selected ? 43 : 0,
                        height: 4,
                        decoration: BoxDecoration(
                          color: green,
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }

  // TEMPORARY DESTINATION PAGES

  Widget _buildPlaceholder(String title, IconData icon) {
    return SafeArea(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48, color: green),
            const SizedBox(height: 14),
            Text(
              title,
              style: const TextStyle(
                fontFamily: 'AdobeSong',
                fontSize: 32,
                color: forest,
              ),
            ),
            const SizedBox(height: 7),
            const Text(
              'This section will be built next.',
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 12,
                color: muted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// PRACTICE DETAIL WIDGET

class _PracticeDetail extends StatelessWidget {
  final IconData icon;
  final String label;

  const _PracticeDetail({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: 21,
          color: const Color(0xFF102D19),
        ),
        const SizedBox(width: 7),
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 12,
            color: Color(0xFF102D19),
          ),
        ),
      ],
    );
  }
}


// GRADIENT CIRCULAR PROGRESS PAINTER

class GradientCircularProgressPainter extends CustomPainter {
  final double progress;

  GradientCircularProgressPainter({
    required this.progress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const double strokeWidth = 10.0;

    final center = Offset(
      size.width / 2,
      size.height / 2,
    );

    final radius =
        (math.min(size.width, size.height) - strokeWidth) / 2;

    final rect = Rect.fromCircle(
      center: center,
      radius: radius,
    );

    // Background track
    final backgroundPaint = Paint()
      ..color = const Color(0xFFECE5D5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..isAntiAlias = true;

    canvas.drawCircle(
      center,
      radius,
      backgroundPaint,
    );

    // Continuous linear gradient (no circular seam)
    final gradient = const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Color(0xFFB9D85B),
        Color(0xFF82A83D),
      ],
    );

    final progressPaint = Paint()
      ..shader = gradient.createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    final clampedProgress = progress.clamp(0.0, 1.0);

    if (clampedProgress >= 0.9999) {
      // Complete circle
      canvas.drawCircle(
        center,
        radius,
        progressPaint,
      );
    } else {
      // Partial progress
      canvas.drawArc(
        rect,
        -math.pi / 2,
        2 * math.pi * clampedProgress,
        false,
        progressPaint,
      );
    }
  }

  @override
  bool shouldRepaint(
    covariant GradientCircularProgressPainter oldDelegate,
  ) {
    return oldDelegate.progress != progress;
  }
}
