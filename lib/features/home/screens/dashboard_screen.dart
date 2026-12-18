
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math' as math;
import '../../practice/screens/practice_screen.dart';
import '../../progress/screens/progress_screen.dart';
import '../../journey/screens/journey_screen.dart';
import '../../more/screens/more_screen.dart';
import 'dart:ui' as ui;
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with TickerProviderStateMixin {
  static const Color forest = Color(0xFF303E20);
  static const Color olive = Color(0xFF303E20);
  static const Color green = Color(0xFF546342);
  static const Color lime = Color(0xFFA3C87E);
  static const Color cream = Color(0xFFF5F2E9);
  static const Color muted = Color(0xFF546342);

  // Change this ONE value to adjust the dashboard's overall vertical length.
  // 1.0 = compact, 1.15 = slightly taller, 1.25 = roomier, 1.4 = much taller.
  static const double _verticalSpacingScale = 1.1;

  double _v(double value) => value * _verticalSpacingScale;

  int _selectedIndex = 0;

late final AnimationController _yinYangController;
late final AnimationController _glowController;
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
}

@override
void dispose() {
  _yinYangController.dispose();
  _glowController.dispose();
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
      'icon': Icons.wb_twilight_rounded,
      'color': const Color(0xFF8A9B52),
    },
    {
      'name': 'Midday',
      'subtitle': 'Solar Noon',
      'time': '12:15 PM',
      'icon': Icons.light_mode_rounded,
      'color': forest,
    },
    {
      'name': 'Afternoon',
      'subtitle': 'Afternoon Flow',
      'time': '03:48 PM',
      'icon': Icons.wb_cloudy_outlined,
      'color': forest,
    },
    {
      'name': 'Sunset',
      'subtitle': 'Evening Calm',
      'time': '05:18 PM',
      'icon': Icons.nights_stay_rounded,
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
    child: Padding(
      padding: EdgeInsets.fromLTRB(20, _v(12), 20, _v(16)),
      child: Column(
        children: [
          _buildDashboardHeader(),
          SizedBox(height: _v(18)),

          Row(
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
                onPressed: () => setState(() => _selectedIndex = 2),
                iconAlignment: IconAlignment.end,
                label: const Text('History'),
                icon: const Icon(
                  Icons.chevron_right_rounded,
                  size: 18,
                ),
                style: TextButton.styleFrom(
                  foregroundColor: olive,
                  padding: EdgeInsets.zero,
                  textStyle: const TextStyle(
                    fontFamily: 'Montserrat',
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: _v(8)),
          _rhythmCard(),

          SizedBox(height: _v(9)),
          _practiceCompletionStrip(),

          SizedBox(height: _v(15)),
          _nextPracticeCompact(),

          SizedBox(height: _v(12)),
          _programmeCard(),
        ],
      ),
    ),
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
            //border: Border.all(color: const Color(0xFFE2E4D7)),
          ),
          child: Image.asset(
            'assets/images/dash_logo.png',
            fit: BoxFit.contain,
          ),
        ),
        const SizedBox(width: 12),
        const Expanded(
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
                'Good evening, Sasha',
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

  return Container(
    padding: EdgeInsets.fromLTRB(16, _v(14), 16, _v(13)),
    decoration: BoxDecoration(
      color: const Color(0xFFFEFCF8),
      borderRadius: BorderRadius.circular(22),
      border: Border.all(color: const Color(0xFFE2E4D7)),
      boxShadow: [
        BoxShadow(
          color: olive.withOpacity(.07),
          blurRadius: 22,
          offset: const Offset(0, 7),
        ),
      ],
    ),
    child: Column(
      children: [
   
SizedBox(
  width: _v(138),
  height: _v(138),
  child: Stack(
    alignment: Alignment.center,
    children: [
      // Original four progress bars — KEEP THESE
      TweenAnimationBuilder<double>(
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

      // Rotating Yin-Yang PNG layers
      AnimatedBuilder(
        animation: _yinYangController,
        builder: (context, child) {
          return Transform.rotate(
            angle: _yinYangController.value * 2 * math.pi,
            child: SizedBox(
  width: _v(78),
  height: _v(78),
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
    ],
  ),
),


        SizedBox(height: _v(9)),
        Text(
          allComplete
              ? 'Daily Rhythm Complete'
              : _completedCount == 0
                  ? 'A New Day of Balance'
                  : 'Your Daily Rhythm',
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontFamily: 'AdobeSong',
            fontSize: 21,
            fontWeight: FontWeight.w700,
            color: forest,
          ),
        ),
        SizedBox(height: _v(3)),
        Text(
          allComplete
              ? 'All four practices completed · Well balanced'
              : '$_completedCount of 4 practices completed today',
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 11,
            color: muted,
          ),
        ),
      ],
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


  Widget _practiceCompletionStrip() {
    final nextIndex = _completedPractices.indexWhere((done) => !done);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: _v(10)),
      decoration: BoxDecoration(
        color: const Color(0xFFFEFCF8),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE2E4D7)),
      ),
      child: Row(
        children: List.generate(4, (index) {
          final practice = _practices[index];
          final completed = _completedPractices[index];
          final isNext = index == nextIndex;
          final color = completed
              ? const Color(0xFF547A2B)
              : isNext
                  ? forest
                  : muted;

          return Expanded(
            child: GestureDetector(
              onTap: () => _togglePractice(index),
              behavior: HitTestBehavior.opaque,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    practice['icon'] as IconData,
                    size: 19,
                    color: color,
                  ),
                  SizedBox(height: _v(8)),
                  Container(
                    height: 5,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      color: completed
                          ? const Color(0xFFA3C87E)
                          : isNext
                              ? forest
                              : const Color(0xFFE5E2DA),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  SizedBox(height: _v(7)),
                  Text(
                    practice['name'] as String,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: 'Montserrat',
                      fontSize: 10,
                      fontWeight: isNext ? FontWeight.w700 : FontWeight.w500,
                      color: color,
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

  Widget _nextPracticeCompact() {
    final nextIndex = _completedPractices.indexWhere((done) => !done);
    final allComplete = nextIndex == -1;

    final Map<String, dynamic>? practice =
        allComplete ? null : _practices[nextIndex];

    return InkWell(
      onTap: () => setState(() => _selectedIndex = 1),
      borderRadius: BorderRadius.circular(19),
      child: Container(
        padding: EdgeInsets.fromLTRB(11, _v(11), 11, _v(11)),
        decoration: BoxDecoration(
          color: const Color(0xFFFEFCF8),
          borderRadius: BorderRadius.circular(19),
          border: Border.all(color: const Color(0xFFE2E4D7)),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(11),
              child: Image.asset(
                'assets/images/morning_practice_bg.png',
                width: 54,
                height: 54,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  width: 54,
                  height: 54,
                  color: const Color(0xFFE5F7CC),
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
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    allComplete
                        ? 'TODAY’S PRACTICE'
                        : 'NEXT PRACTICE · ${practice!['subtitle']}',
                    style: const TextStyle(
                      fontFamily: 'Montserrat',
                      fontSize: 9,
                      letterSpacing: .75,
                      fontWeight: FontWeight.w600,
                      color: muted,
                    ),
                  ),
                  SizedBox(height: _v(4)),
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
                      color: forest,
                    ),
                  ),
                  SizedBox(height: _v(3)),
                  Text(
                    allComplete
                        ? 'You have completed your daily rhythm'
                        : 'Starts at ${practice!['time']} · 10 min',
                    style: const TextStyle(
                      fontFamily: 'Montserrat',
                      fontSize: 10,
                      color: muted,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 5),
            const Icon(
              Icons.chevron_right_rounded,
              color: muted,
              size: 21,
            ),
          ],
        ),
      ),
    );
  }

  Widget _programmeCard() {
    const int currentDay = 24;
    const double progress = currentDay / 100;

    return InkWell(
      onTap: () => setState(() => _selectedIndex = 3),
      borderRadius: BorderRadius.circular(17),
      child: Container(
        padding: EdgeInsets.fromLTRB(13, _v(13), 13, _v(13)),
        decoration: BoxDecoration(
          color: const Color(0xFFFEFCF8),
          borderRadius: BorderRadius.circular(17),
          border: Border.all(color: const Color(0xFFE2E4D7)),
        ),
        child: Column(
          children: [
            Row(
              children: [
                const Icon(Icons.spa_outlined, color: forest, size: 21),
                const SizedBox(width: 9),
                const Expanded(
                  child: Text(
                    '100-Day Programme',
                    style: TextStyle(
                      fontFamily: 'Montserrat',
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: forest,
                    ),
                  ),
                ),
                const Text(
                  'Day 24 / 100',
                  style: TextStyle(
                    fontFamily: 'Montserrat',
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: forest,
                  ),
                ),
                const SizedBox(width: 3),
                const Icon(
                  Icons.chevron_right_rounded,
                  color: muted,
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
                backgroundColor: Color(0xFFE5E2DA),
                valueColor: AlwaysStoppedAnimation(Color(0xFFA3C87E)),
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
                      color: muted,
                    ),
                  ),
                ),
                Text(
                  '76 days left',
                  style: TextStyle(
                    fontFamily: 'Montserrat',
                    fontSize: 10,
                    color: muted,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // GREETING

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
        Color(0xFF789A2D),
        Color(0xFF4F6F1D),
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
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: completed
                              ? green
                              : const Color(0xFFE8E6DC),
                          border: Border.all(
                            color: completed
                                ? green
                                : const Color(0xFFD2D0C5),
                            width: 1.5,
                          ),
                        ),
                        child: Icon(
                          Icons.check_rounded,
                          color: completed
                              ? Colors.white
                              : const Color(0xFFAAA99F),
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
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: 58,
                        height: 34,
                        decoration: BoxDecoration(
                          color: selected ? const Color(0xFFE8F4D5) : Colors.transparent,
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child: Icon(item.$1, size: 22, color: forest),
                      ),
                      const SizedBox(height: 3),
                      Text(item.$2, style: TextStyle(fontFamily: 'Montserrat', fontSize: 11, fontWeight: selected ? FontWeight.w700 : FontWeight.w500, color: forest)),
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

class _CountBadge extends StatelessWidget {
  const _CountBadge({required this.count});
  final int count;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
    decoration: BoxDecoration(color: const Color(0xFFD7E9BE), borderRadius: BorderRadius.circular(20)),
    child: Text('$count of 4', style: const TextStyle(fontFamily: 'Montserrat', fontSize: 11, color: Color(0xFF102D19), fontWeight: FontWeight.w600)),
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

  static const Color _forest = Color(0xFF303E20);
  static const Color _lime = Color(0xFFA3C87E);
  static const Color _paper = Color(0xFFF5F2E9);
  static const Color _track = Color(0xFFE5E2DA);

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
