
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math' as math;
import '../../practice/screens/practice_screen.dart';
import '../../progress/screens/progress_screen.dart';
import '../../journey/screens/journey_screen.dart';
import '../../more/screens/more_screen.dart';
import 'dart:ui' as ui;
import 'package:flutter_svg/flutter_svg.dart';
import 'package:firebase_auth/firebase_auth.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with TickerProviderStateMixin {
  static const Color forest = Color(0xFF2F3A26);
  static const Color olive = Color(0xFF2F3A26);
  static const Color green = Color(0xFF5A6552);
  static const Color lime = Color(0xFFA3C87E);
  static const Color cream = Color(0xFFE6EEDB);
  static const Color muted = Color(0xFF5A6552);
  static const Color brightLime = Color(0xFFF0FE7E);
  static const Color cardWhite = Color(0xFFFFFFFF);
  static const Color cardBorder = Color(0xFFD4E0C5);
  static const Color warmWhite = Color(0xFFF7FAF3);
  static const Color programmeGreen = Color(0xFF334422);
  static const Color programmeTrack = Color(0xFF445930);
  // Change this ONE value to adjust the dashboard's overall vertical length.
  // 1.0 = compact, 1.15 = slightly taller, 1.25 = roomier, 1.4 = much taller.
  static const double _verticalSpacingScale = 1.1;

  double _v(double value) => value * _verticalSpacingScale;

  int _selectedIndex = 2;

late final AnimationController _yinYangController;
late final AnimationController _glowController;
late final AnimationController _entranceController;
@override
void initState() {
  super.initState();

  _yinYangController = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 24),
  );

  _glowController = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 3),
  );

  _entranceController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2400),
  );

  WidgetsBinding.instance.addPostFrameCallback((_) {
    if (mounted) {
      _entranceController.forward(from: 0.0);
    }
  });
}




@override
void dispose() {
  _yinYangController.dispose();
  _glowController.dispose();
  _entranceController.dispose();
  super.dispose();
}

  final List<bool> _completedPractices = [
    true,
    true,
    true,
    false,
  ];
final List<Map<String, dynamic>> _practices = [
  {
    'name': 'Sunrise',
    'subtitle': 'First Light',
    'time': '06:42 AM',
    'image': 'sunrise.svg',
    'color': const Color(0xFF5A6552),
  },
  {
    'name': 'Midday',
    'subtitle': 'Solar Noon',
    'time': '12:15 PM',
    'image': 'midday.svg',
    'color': forest,
  },
  {
    'name': 'Afternoon',
    'subtitle': 'Afternoon Flow',
    'time': '03:48 PM',
    'image': 'afternoon.svg',
    'color': forest,
  },
  {
    'name': 'Sunset',
    'subtitle': 'Evening Calm',
    'time': '05:18 PM',
    'image': 'sunset.svg',
    'color': forest,
  },
];
  int get _completedCount =>
      _completedPractices.where((completed) => completed).length;
void _togglePractice(int index) {
  setState(() {
    _completedPractices[index] = !_completedPractices[index];
  });

  if (_completedCount == 4) {
    if (!_yinYangController.isAnimating) {
      _yinYangController.repeat();
    }

    if (!_glowController.isAnimating) {
      _glowController.repeat(reverse: true);
    }
  } else {
    _yinYangController
      ..stop()
      ..reset();

    _glowController
      ..stop()
      ..reset();
  }
}

  void _goToPage(int index) {
    if (index < 0 || index >= 5 || index == _selectedIndex) return;

    setState(() {
      _selectedIndex = index;
    });
  }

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

  Widget _fadeIn({
    required Widget child,
    required double start,
    required double end,
  }) {
    return FadeTransition(
      opacity: CurvedAnimation(
        parent: _entranceController,
        curve: Interval(start, end, curve: Curves.easeOut),
      ),
      child: child,
    );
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
      backgroundColor: const Color(0xFFF4F3E3),

      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 400),
        reverseDuration: const Duration(milliseconds: 400),
        layoutBuilder: (currentChild, previousChildren) {
          return Stack(
            fit: StackFit.expand,
            children: <Widget>[
              ...previousChildren,
              if (currentChild != null) currentChild,
            ],
          );
        },
        transitionBuilder: (child, animation) {
          final curvedAnimation = CurvedAnimation(
            parent: animation,
            curve: Curves.easeInOut,
            reverseCurve: Curves.easeInOut,
          );

          return FadeTransition(
            opacity: curvedAnimation,
            child: child,
          );
        },
        child: KeyedSubtree(
          key: ValueKey<int>(_selectedIndex),
         child: [
  const PracticeScreen(), // 0
  const ProgressScreen(), // 1
  _buildHome(),           // 2
  const JourneyScreen(),  // 3
  const MoreScreen(),     // 4
][_selectedIndex],
        ),
      ),

      bottomNavigationBar: _fadeIn(
        start: 0.25,
        end: 0.49,
        child: _buildBottomNavigation(),
      ),
    ),
  );
}

  Widget _buildHome() {
  return LayoutBuilder(
    builder: (context, constraints) {
      return Stack(
        children: [
          // Main background image with independent entrance fade
          Positioned(
            left: 0,
            top: constraints.maxHeight * 0.185,
            width: constraints.maxWidth,
            height: constraints.maxHeight * 0.85,
            child: AnimatedBuilder(
              animation: _entranceController,
              builder: (context, child) {
                final opacity = Curves.easeInOut.transform(
                  (_entranceController.value / 0.7).clamp(0.0, 1.0),
                );

                return Opacity(
                  opacity: opacity,
                  child: child,
                );
              },
              child: Image.asset(
                'assets/images/bg.png',
                fit: BoxFit.cover,
                alignment: Alignment.center,
              ),
            ),
          ),

          // Feathered circular fade behind Yin Yang and Rhythm Painter
          Positioned(
            top: constraints.maxHeight * 0.219,
            left: 0,
            right: 0,
            child: IgnorePointer(
              child: Center(
                child: _fadeIn(
                  start: 0.0,
                  end: 0.7,
                  child: Image.asset(
                    'assets/images/rhythm_fade.png',
                    width: constraints.maxWidth * 0.58,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
          ),

          // Dashboard content
          SafeArea(
            bottom: false,
            child: Padding(
              padding: EdgeInsets.fromLTRB(
  20,
  12, // Match ProgressScreen's header position
  20,
  _v(16),
),
              child: Column(
                children: [
                  _fadeIn(
                   start: 0.25,
                  end: 0.49,
                    child: _buildDashboardHeader(),
                  ),

                  SizedBox(height: _v(18)),

                  _fadeIn(
                  start: 0.25,
                  end: 0.49,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const Text(
                          "Today's Rhythm",
                          style: TextStyle(
                            fontFamily: 'AdobeSong',
                            fontSize: 23,
                            fontWeight: FontWeight.w700,
                            color: forest,
                          ),
                        ),
                        const SizedBox(width: 10),
                        _CountBadge(count: _completedCount),
                        const Spacer(),
                        TextButton.icon(
                          onPressed: () => _goToPage(1),
                          iconAlignment: IconAlignment.end,
                          label: const Text('History'),
                          icon: const Icon(
                            Icons.chevron_right_rounded,
                            size: 18,
                          ),
                          style: TextButton.styleFrom(
                            foregroundColor: olive,
                            padding: EdgeInsets.zero,
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: _v(8)),

                  _rhythmCard(),

                  SizedBox(height: _v(9)),

                  SizedBox(height: _v(0)),

                  _fadeIn(
                 start: 0.25,
                  end: 0.49,
                    child: _nextPracticeCompact(),
                  ),

                  SizedBox(height: _v(12)),

                  _fadeIn(
                 start: 0.25,
                  end: 0.49,
                    child: _programmeCard(),
                  ),

                  SizedBox(height: _v(14)),

                  _fadeIn(
                    start: 0.30,
                    end: 0.55,
                    child: _buildStreakSummary(),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    },
  );
}

  Widget _buildDashboardHeader() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 48,
          height: 48,
          //padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            color: const Color.fromARGB(0, 229, 247, 204),
            //borderRadius: BorderRadius.circular(9),
            //border: Border.all(color: const Color(0xFFD4E0C5)),
          ),
          child: Image.asset(
            'assets/images/dash_logo.png',
            fit: BoxFit.contain,
          ),
        ),
        const SizedBox(width: 12),
         Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '4TIMES4HEALTH',
                style: TextStyle(
                  fontFamily: 'Montserrat',
                  fontSize: 10,
                  letterSpacing: 1.15,
                  fontWeight: FontWeight.w600,
                  color: muted,
                ),
              ),
              SizedBox(height: 3),
              Text(
  'Good evening, ${FirebaseAuth.instance.currentUser?.displayName?.split(' ').first ?? 'there'}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontFamily: 'AdobeSong',
                  fontSize: 27,
                  height: 1.08,
                  fontWeight: FontWeight.w700,
                  color: forest,
                ),
              ),
              SizedBox(height: 5),
              Row(
                children: [
                  Icon(Icons.location_on_outlined, size: 14, color: muted),
                  SizedBox(width: 3),
                  Text(
                    'San Francisco',
                    style: TextStyle(
                      fontFamily: 'Montserrat',
                      fontSize: 11,
                      color: muted,
                    ),
                  ),
                  SizedBox(width: 7),
                  Text('·', style: TextStyle(color: muted)),
                  SizedBox(width: 7),
                  //Icon(Icons.offline_pin_outlined, size: 14, color: muted),
                  //SizedBox(width: 3),
                  /*Text(
                    'Offline ready',
                    style: TextStyle(
                      fontFamily: 'Montserrat',
                      fontSize: 11,
                      color: muted,
                    ),
                  ),*/
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

Widget _rhythmCard() {
  final allComplete = _completedCount == 4;

  final heading = allComplete
      ? 'Daily Rhythm Complete'
      : _completedCount == 0
          ? 'A New Day of Balance'
          : 'Your Daily Rhythm';

  final subtitle = allComplete
      ? 'All four practices completed · Well balanced'
      : '$_completedCount of 4 practices completed today';

  Widget rhythmIcon(int index, String name) {
    final completed = _completedPractices[index];
    final nextIndex = _completedPractices.indexWhere((done) => !done);
    final isNext = index == nextIndex;
    final segmentColor = completed
        ? const Color(0xFFB4CE5D)
        : isNext
            ? const Color(0xFF8EAD62)
            : const Color(0xFFE5EEDB);

    return GestureDetector(
      onTap: () => _togglePractice(index),
      behavior: HitTestBehavior.opaque,
      child: Semantics(
        button: true,
        label: '$name ${completed ? 'completed' : 'not completed'}',
        child: Container(
          width: _v(36),
          height: _v(36),
          decoration: BoxDecoration(
            color: segmentColor,
            shape: BoxShape.circle,
            border: Border.all(color: segmentColor.withOpacity(0.9)),
            boxShadow: [
              BoxShadow(
                color: forest.withOpacity(0.09),
                blurRadius: 5,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: SvgPicture.asset(
            'assets/images/${_practices[index]['image']}',
            width: _v(19),
            height: _v(19),
            fit: BoxFit.contain,
            colorFilter: ColorFilter.mode(
              isNext ? const Color(0xFFF5F2E9) : const Color(0xFF303E20),
              BlendMode.srcIn,
            ),
          ),
        ),
      ),
    );
  }

  return AnimatedSize(
    duration: const Duration(milliseconds: 500),
    curve: Curves.easeInOutCubic,
    alignment: Alignment.center,
    clipBehavior: Clip.none,
    child: Container(
      padding: EdgeInsets.fromLTRB(16, _v(10), 16, _v(13)),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        children: [
          SizedBox(
            width: _v(200),
            height: _v(170),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned(
                  top: _v(5),
                  left: _v(8),
                  child: rhythmIcon(0, 'Sunrise'),
                ),
                Positioned(
                  top: _v(5),
                  right: _v(8),
                  child: rhythmIcon(1, 'Midday'),
                ),
                Positioned(
                  bottom: _v(5),
                  left: _v(8),
                  child: rhythmIcon(3, 'Sunset'),
                ),
                Positioned(
                  bottom: _v(5),
                  right: _v(8),
                  child: rhythmIcon(2, 'Afternoon'),
                ),
                SizedBox(
                  width: _v(138),
                  height: _v(138),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      _fadeIn(
                        start: 0.25,
                        end: 0.49,
                        child: TweenAnimationBuilder<double>(
                          key: ValueKey(_completedCount),
                          tween: Tween<double>(begin: 0, end: 1),
                          duration: const Duration(milliseconds: 900),
                          curve: Curves.easeInOut,
                          builder: (context, animationValue, child) {
                            return CustomPaint(
                              size: Size.infinite,
                              painter: _RhythmPainter(
                                _completedCount,
                                animationValue,
                                0,
                              ),
                            );
                          },
                        ),
                      ),
                      _fadeIn(
                        start: 0.25,
                        end: 0.49,
                        child: AnimatedBuilder(
                          animation: _yinYangController,
                          builder: (context, child) {
                            return Transform.rotate(
                              angle: _yinYangController.value * 2 * math.pi,
                              child: SizedBox(
                                width: _v(108),
                                height: _v(108),
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    Image.asset(
                                      'assets/images/yin_empty.png',
                                      fit: BoxFit.contain,
                                    ),
                                    _yinLayer('yin_morn.png', 0),
                                    _yinLayer('yin_mid.png', 1),
                                    _yinLayer('yin_aft.png', 2),
                                    _yinLayer('yin_night.png', 3),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: _v(7)),
          _fadeIn(
            start: 0.25,
            end: 0.49,
            child: _SequentialFadeText(
              text: heading,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: 'AdobeSong',
                fontSize: 21,
                fontWeight: FontWeight.w700,
                color: forest,
              ),
            ),
          ),
          SizedBox(height: _v(3)),
          _fadeIn(
            start: 0.25,
            end: 0.49,
            child: _SequentialFadeText(
              text: subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 11,
                color: muted,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}


Widget _yinLayer(String image, int index) {
  return AnimatedOpacity(
    opacity: _completedPractices[index] ? 1.0 : 0.0,
    duration: const Duration(milliseconds: 900),
    curve: Curves.easeInOut,
    child: AnimatedBuilder(
      animation: _glowController,
      builder: (context, child) {
        final sigma = _completedCount == 4
            ? 2.0 + (_glowController.value * 6.0)
            : 2.0;

        return Stack(
          fit: StackFit.expand,
          children: [
            ImageFiltered(
              imageFilter: ui.ImageFilter.blur(
                sigmaX: sigma,
                sigmaY: sigma,
              ),
              child: ColorFiltered(
                colorFilter: const ColorFilter.mode(
                  Color(0xFFA3C87E),
                  BlendMode.srcIn,
                ),
                child: Image.asset(
                  'assets/images/$image',
                  fit: BoxFit.contain,
                ),
              ),
            ),
            Image.asset(
              'assets/images/$image',
              fit: BoxFit.contain,
            ),
          ],
        );
      },
    ),
  );
}


Widget _nextPracticeCompact() {
  final nextIndex = _completedPractices.indexWhere((done) => !done);
  final allComplete = nextIndex == -1;

  final Map<String, dynamic>? practice =
      allComplete ? null : _practices[nextIndex];

  return InkWell(
    onTap: () => _goToPage(0),
    borderRadius: BorderRadius.circular(19),
    child: Container(
      padding: EdgeInsets.fromLTRB(11, _v(11), 11, _v(11)),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(19),
        image: const DecorationImage(
          image: AssetImage('assets/images/bgbutton.png'),
          fit: BoxFit.fill,
        ),
        boxShadow: [
          BoxShadow(
            color: olive.withOpacity(0.10),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          // PRACTICE IMAGE WITH SHADOW
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(11),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.30),
                  blurRadius: 5,
                  offset: const Offset(0, 0.5),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(11),
              child: Image.asset(
                'assets/images/morning_practice_bg.png',
                width: 54,
                height: 54,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  width: 54,
                  height: 54,
                  color: const Color(0xFFE6EEDB),
                  child: Icon(
                    allComplete
                        ? Icons.check_rounded
                        : practice!['icon'] as IconData,
                    color: forest,
                    size: 27,
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // LABEL
                Text(
                  allComplete
                      ? 'TODAY’S PRACTICE'
                      : 'NEXT PRACTICE · ${practice!['subtitle']}',
                  style: const TextStyle(
                    fontFamily: 'MontserratNormal',
                    fontSize: 9,
                    letterSpacing: .75,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFFFDF9E5),
                    shadows: [
                      Shadow(
                        color: Color(0x99000000),
                        blurRadius: 5,
                  offset: const Offset(0, 0.5),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: _v(4)),

                // MAIN TITLE
                Text(
                  allComplete
                      ? 'All practices complete'
                      : '${practice!['name']} · Guided Qigong',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: 'AdobeSong',
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFFFDF9E5),
                    shadows: [
                      Shadow(
                        color: Color(0x99000000),
                       blurRadius: 5,
                  offset: const Offset(0, 0.5),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: _v(3)),

                // SUBTITLE
                Text(
                  allComplete
                      ? 'You have completed your daily rhythm'
                      : 'Starts at ${practice!['time']} · 10 min',
                  style: const TextStyle(
                    fontFamily: 'MontserratNormal',
                    fontSize: 10,
                    color: Color(0xFFFDF9E5),
                    fontWeight: FontWeight.w400,
                    shadows: [
                      Shadow(
                        color: Color(0x99000000),
                       blurRadius: 5,
                  offset: const Offset(0, 0.5),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 5),

          // CHEVRON WITH SHADOW
          const Icon(
            Icons.chevron_right_rounded,
            color: Color(0xFFFDF9E5),
            size: 21,
            shadows: [
              Shadow(
                color: Color(0x99000000),
               blurRadius: 5,
                  offset: const Offset(0, 0.5),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

  
  Widget _buildStreakSummary() {
    const currentStreak = 24;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: _v(48),
          height: _v(48),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: const Color(0xFFD7E9BE),
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFFE2E4D7)),
          ),
          child: Transform.translate(
  offset: const Offset(0, -2),
  child: Text(
    '$currentStreak',
    style: const TextStyle(
      fontFamily: 'AdobeSong',
      fontSize: 27,
      height: 1,
      fontWeight: FontWeight.w700,
      color: Color(0xFF121F05),
    ),
  ),
),
        ),
        SizedBox(width: _v(12)),
        Container(
          width: 1,
          height: _v(34),
          color: const Color(0xFFE2E4D7),
        ),
        SizedBox(width: _v(12)),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'DAY STREAK',
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 11,
                letterSpacing: 1.1,
                fontWeight: FontWeight.w600,
                color: Color(0xFF546342),
              ),
            ),
            SizedBox(height: 3),
            Text(
              'Unbroken daily practice',
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 11,
                color: Color(0xFF45483F),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _programmeCard() {
  const int currentDay = 24;
  const double progress = currentDay / 100;

  return InkWell(
    onTap: () => _goToPage(3),
    borderRadius: BorderRadius.circular(17),
    child: Container(
      decoration: BoxDecoration(
        color: programmeGreen,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: programmeGreen),
        boxShadow: [
          BoxShadow(
            color: forest.withOpacity(0.16),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(17),
        child: Stack(
          children: [
          Positioned.fill(
  child: Image.asset(
    'assets/images/bgdark.png',
    repeat: ImageRepeat.repeat,
    fit: BoxFit.none,
    scale: 4.0,
    alignment: Alignment.topLeft,
    filterQuality: FilterQuality.high,
  ),
),

            // Card content with independent padding
            Padding(
              padding: EdgeInsets.fromLTRB(13, _v(13), 13, _v(13)),
              child: Column(
                children: [
                  Row(
                    children: [
                      SvgPicture.asset(
  'assets/images/lotus.svg',
  width: 21,
  height: 21,
  
),
                      const SizedBox(width: 9),
                      const Expanded(
                        child: Text(
                          '90-Day Programme',
                          style: TextStyle(
                            fontFamily: 'MontserratNormal',
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                            color: Color(0xFFF7FAF3),
                          ),
                        ),
                      ),
                      const Text(
                        'Day 24 / 100',
                        style: TextStyle(
                          fontFamily: 'MontserratNormal',
                          fontSize: 11,
                          fontWeight: FontWeight.w400,
                          color: brightLime,
                        ),
                      ),
                      const SizedBox(width: 3),
                      const Icon(
                        Icons.chevron_right_rounded,
                        color: Color(0xFFA3C87E),
                        size: 18,
                      ),
                    ],
                  ),
                  SizedBox(height: _v(9)),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: const LinearProgressIndicator(
                      value: progress,
                      minHeight: 6,
                      backgroundColor: Color(0xFF5A6552),
                      valueColor: AlwaysStoppedAnimation(
                        brightLime,
                      ),
                    ),
                  ),
                  SizedBox(height: _v(7)),
                  const Row(
                    children: [
                      Expanded(
                        child: Text(
                          'First quarter · Steady root',
                          style: TextStyle(
                            fontFamily: 'Montserrat',
                            fontSize: 10,
                            color: Color(0xFFF7FAF3),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Text(
                        '76 days left',
                        style: TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize: 10,
                          color: Color(0xFFF7FAF3),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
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

Widget _buildGreeting() {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      Transform.translate(
        offset: const Offset(3.5, 4.5),
        child: Image.asset(
          'assets/images/dash_logo.png',
          width: 48,
          height: 48,
          fit: BoxFit.contain,
        ),
      ),
      const SizedBox(width: 13.5),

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
                fontSize: 28,
                height: 1.6,
                fontWeight: FontWeight.w600,
                color: forest,
              ),
            ),
            Text(
              'Sasha',
              style: TextStyle(
                fontFamily: 'AdobeSong',
                fontSize: 42,
                height: 0.55,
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
          child: Image.network(
  FirebaseAuth.instance.currentUser?.photoURL ?? '',
  fit: BoxFit.cover,
  errorBuilder: (context, error, stackTrace) {
    return Container(
      color: const Color(0xFFE6EEDB),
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
    'assets/images/bgbutton.png',
  ),
  fit: BoxFit.fill,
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
      label: '10 min',
    ),

    Padding(
      padding: EdgeInsets.symmetric(horizontal: 6),
      child: SizedBox(
        height: 18,
        child: VerticalDivider(
          width: 1,
          thickness: 1,
          color: muted,
        ),
      ),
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
              backgroundColor: Colors.transparent,
              foregroundColor: Colors.white,
              shadowColor: Colors.transparent,
              surfaceTintColor: Colors.transparent,
              elevation: 0,
              padding: EdgeInsets.zero,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(35),
              ),
            ),
           child: Ink(
  width: double.infinity,
  height: 50,
  decoration: BoxDecoration(
    gradient: const LinearGradient(
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
      colors: [
        Color(0xFF334422),
        Color(0xFF2F3A26),
      ],
    ),
    borderRadius: BorderRadius.circular(35),
  ),
  child: const Center(
    child: Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.play_arrow_rounded, size: 27),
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
  mainAxisSize: MainAxisSize.min,
  children: [
    Text(
      '$_completedCount of 4',
      style: const TextStyle(
        fontFamily: 'AdobeSong',
        fontSize: 31,
        height: 1.0,
        letterSpacing: -0.5,
        fontWeight: FontWeight.w700,
        color: forest,
      ),
    ),
    const Text(
      'practices',
      style: TextStyle(
        fontFamily: 'Montserrat',
        fontSize: 14,
        height: 1.5,
        letterSpacing: 0.3,
        color: forest,
        fontWeight: FontWeight.w600,
      ),
    ),
    const Text(
      'complete',
      style: TextStyle(
        fontFamily: 'Montserrat',
        fontSize: 14,
        height: 1,
        letterSpacing: 0.3,
        color: forest,
        fontWeight: FontWeight.w600,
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
                  fontSize: 23.5,
                  height: 1.04,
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
                   color: Color(0xFF445930),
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
                             Color(0xFFA3C87E),
                             Color(0xFF5A6552),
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
    // Morning is the next exercise in this dashboard.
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
                        ? const Color(0xFFE6EEDB)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(19),
                    border: isNext
                        ? Border.all(
                            color: const Color(0xFFA3C87E),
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
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: completed
                              ? green
                              : const Color(0xFFD4E0C5),
                          border: Border.all(
                            color: completed
                                ? green
                                : const Color(0xFFD4E0C5),
                            width: 1.5,
                          ),
                        ),
                        child: Icon(
                          Icons.check_rounded,
                          color: completed
                              ? Colors.white
                              : const Color(0xFF5A6552),
                          size: 21,
                        ),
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
                        color: const Color(0xFF334422),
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
    ('bottom_menu_svg_practice.svg', 'Practice'),
    ('bottom_menu_svg_progress.svg', 'Progress'),
    ('bottom_menu_svg_home.svg', 'Home'), 
    ('bottom_menu_svg_journey.svg', 'Journey'),
    ('bottom_menu_svg_more.svg', 'More'),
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
                onTap: () => _goToPage(index),
                behavior: HitTestBehavior.opaque,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 58,
                      height: 34,
                     decoration: BoxDecoration(
  color: Colors.transparent,
  borderRadius: BorderRadius.circular(22),
),
                        
                      child: Center(
                        child: SvgPicture.asset(
                          'assets/images/${item.$1}',
                          width: 24,
                          height: 24,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      item.$2,
                      style: TextStyle(
                        fontFamily: 'Montserrat',
                        fontSize: 11,
                        fontWeight: selected
                            ? FontWeight.w700
                            : FontWeight.w500,
                        color: forest,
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

class _CountBadge extends StatelessWidget {
  const _CountBadge({required this.count});
  final int count;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
    decoration: BoxDecoration(color: const Color(0xFFD2EA80), borderRadius: BorderRadius.circular(20)),
    child: Text('$count of 4', style: const TextStyle(fontFamily: 'Montserrat', fontSize: 11, color: Color(0xFF2F3A26), fontWeight: FontWeight.w600)),
  );
}class _RhythmPainter extends CustomPainter {
  _RhythmPainter(
  this.completedCount,
  this.animationValue,
  this.rotation,
);

final int completedCount;
final double animationValue;
final double rotation;

  static const Color _forest = Color(0xFF8EAD62);
  static const Color _lime = Color(0xFFB4CE5D);
  static const Color _paper = Color(0xFFFFFFFF);
  static const Color _track = Color(0xFFE5EEDB);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final ringRadius = size.width * .455;
    final ringRect = Rect.fromCircle(
      center: center,
      radius: ringRadius,
    );

    // Draw all four grey background sections first.
    final trackPaint = Paint()
      ..color = _track
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    for (var i = 0; i < 4; i++) {
      final start = math.pi / 2 + (i * math.pi / 2) + .075;

      canvas.drawArc(
        ringRect,
        start,
        math.pi / 2 - .15,
        false,
        trackPaint,
      );
    }

    // Draw completed sections and the next practice.
    for (var i = 0; i < 4; i++) {
      final start = math.pi / 2 + (i * math.pi / 2) + .075;
      final sweep = math.pi / 2 - .15;

      Color segmentColor;
      double glowOpacity = 0;

      if (i < completedCount - 1) {
        // Previously completed: stay light green.
        segmentColor = _lime;
        glowOpacity = 0.65;
      } else if (i == completedCount - 1 && completedCount > 0) {
        // Newly completed: dark green fades into light green.
        segmentColor = Color.lerp(
          _forest,
          _lime,
          animationValue,
        )!;
        glowOpacity = 0.65 * animationValue;
      } else if (i == completedCount && completedCount < 4) {
        // New next practice: grey fades into dark green.
        segmentColor = Color.lerp(
          _track,
          _forest,
          animationValue,
        )!;
      } else {
        // Remaining incomplete sections stay grey.
        continue;
      }

      // Glow behind completed sections.
      if (glowOpacity > 0) {
        final glowPaint = Paint()
          ..color = _lime.withOpacity(glowOpacity)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 8
          ..strokeCap = StrokeCap.round
          ..maskFilter = const MaskFilter.blur(
            BlurStyle.normal,
            7,
          )
          ..isAntiAlias = true;

        canvas.drawArc(
          ringRect,
          start,
          sweep,
          false,
          glowPaint,
        );
      }

      // Draw the segment colour.
      final segmentPaint = Paint()
        ..color = segmentColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 8
        ..strokeCap = StrokeCap.round
        ..isAntiAlias = true;

      canvas.drawArc(
        ringRect,
        start,
        sweep,
        false,
        segmentPaint,
      );
    }

    // Central yin-yang design.


   
  }

 @override
bool shouldRepaint(covariant _RhythmPainter oldDelegate) =>
    oldDelegate.completedCount != completedCount ||
    oldDelegate.animationValue != animationValue ||
    oldDelegate.rotation != rotation;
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
          color: const Color(0xFF2F3A26),
        ),
        const SizedBox(width: 7),
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 12,
            color: Color(0xFF2F3A26),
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
      ..color = const Color(0xFF445930)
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
        Color(0xFFA3C87E),
        Color(0xFF5A6552),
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



class _SeigaihaPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const double tileWidth = 48;
    const double tileHeight = 24;

    final paint = Paint()
      ..color = const Color(0xFF334422)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.3
      ..isAntiAlias = true;

    // Draw repeating Japanese wave/fan pattern.
    for (double y = -tileHeight; y < size.height + tileHeight; y += tileHeight) {
      for (double x = -tileWidth; x < size.width + tileWidth; x += tileWidth) {
        final centers = [
          Offset(x + 24, y),
          Offset(x, y + 12),
          Offset(x + 48, y + 12),
          Offset(x + 24, y + 24),
        ];

        for (final center in centers) {
          for (final radius in [24.0, 18.0, 12.0, 6.0]) {
            canvas.drawCircle(
              center,
              radius,
              paint,
            );
          }
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant _SeigaihaPainter oldDelegate) => false;
}
class _SequentialFadeText extends StatefulWidget {
  const _SequentialFadeText({
    required this.text,
    required this.style,
    this.textAlign = TextAlign.start,
  });

  final String text;
  final TextStyle style;
  final TextAlign textAlign;

  @override
  State<_SequentialFadeText> createState() =>
      _SequentialFadeTextState();
}

class _SequentialFadeTextState extends State<_SequentialFadeText>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late String _displayedText;

  int _transitionId = 0;

  @override
  void initState() {
    super.initState();

    _displayedText = widget.text;

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
      value: 1.0,
    );
  }

  @override
  void didUpdateWidget(covariant _SequentialFadeText oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.text != widget.text) {
      _runTransition(widget.text);
    }
  }

  Future<void> _runTransition(String nextText) async {
    final transitionId = ++_transitionId;

    // Fade the current text completely out.
    await _controller.reverse();

    if (!mounted || transitionId != _transitionId) return;

    // Replace the text while fully transparent.
    setState(() {
      _displayedText = nextText;
    });

    // Fade the new text in.
    await _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _controller,
      child: Text(
        _displayedText,
        textAlign: widget.textAlign,
        style: widget.style,
      ),
    );
  }
}