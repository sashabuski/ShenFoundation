import 'package:flutter/material.dart';

class JourneyScreen extends StatelessWidget {
  const JourneyScreen({super.key});

  static const Color forest = Color(0xFF102D19);
  static const Color green = Color(0xFF5F7727);
  static const Color lime = Color(0xFFA3C77D);
  static const Color cream = Color(0xFFFFF8EC);
  static const Color muted = Color(0xFF626957);
  static const Color track = Color(0xFFECE5D5);

  static const int currentDay = 37;
  static const double progress = currentDay / 100;

  static const List<_JourneyMilestone> milestones = [
    _JourneyMilestone(
      range: 'Days 1 – 25',
      title: 'Build the foundation',
      completed: true,
    ),
    _JourneyMilestone(
      range: 'Days 26 – 50',
      title: 'Deepen your practice',
      completed: false,
      current: true,
    ),
    _JourneyMilestone(
      range: 'Days 51 – 75',
      title: 'Strengthen and integrate',
      completed: false,
    ),
    _JourneyMilestone(
      range: 'Days 76 – 100',
      title: 'Stabilise and sustain',
      completed: false,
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
            SliverToBoxAdapter(child: _buildHeader()),
            SliverToBoxAdapter(child: _buildMountainHero()),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(26, 16, 26, 30),
              sliver: SliverList(
                delegate: SliverChildListDelegate(
                  [
                    const Text(
                      'Day $currentDay of 100',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'AdobeSong',
                        fontSize: 32,
                        height: 1.1,
                        fontWeight: FontWeight.w700,
                        color: forest,
                      ),
                    ),
                    const SizedBox(height: 19),
                    _buildOverallProgress(),
                    const SizedBox(height: 20),
                    ...milestones.map(_buildMilestone),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 8, 18, 12),
      child: Row(
        children: [
          const SizedBox(width: 42),
          const Expanded(
            child: Text(
              '100-Day Journey',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'AdobeSong',
                fontSize: 27,
                height: 1.1,
                fontWeight: FontWeight.w700,
                color: forest,
              ),
            ),
          ),
          const SizedBox(width: 42),
        ],
      ),
    );
  }

  Widget _buildMountainHero() {
    return SizedBox(
      height: 178,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/dashboard_background.png',
            fit: BoxFit.cover,
            alignment: const Alignment(0, -0.12),
          ),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Color(0x00FFF8EC),
                  Color(0xFFFFF8EC),
                ],
                stops: [0.35, 0.72, 1],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOverallProgress() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Stack(
        children: [
          Container(
            height: 13,
            color: track,
          ),
          FractionallySizedBox(
            widthFactor: progress,
            child: Container(
              height: 13,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFFB9D85B),
                    Color(0xFF789D36),
                  ],
                ),
                borderRadius: BorderRadius.all(Radius.circular(20)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMilestone(_JourneyMilestone milestone) {
    final active = milestone.current;

    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 43,
            height: 43,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: milestone.completed
                  ? green
                  : active
                      ? const Color(0xFFE7EEDB)
                      : Colors.transparent,
              border: milestone.completed
                  ? null
                  : Border.all(
                      color: active ? green : const Color(0xFFB6B39F),
                      width: 2,
                    ),
              boxShadow: milestone.completed
                  ? [
                      BoxShadow(
                        color: green.withOpacity(0.18),
                        blurRadius: 9,
                        offset: const Offset(0, 3),
                      ),
                    ]
                  : null,
            ),
            child: milestone.completed
                ? const Icon(
                    Icons.check_rounded,
                    color: Colors.white,
                    size: 27,
                  )
                : active
                    ? const Icon(
                        Icons.circle,
                        color: green,
                        size: 12,
                      )
                    : null,
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  milestone.range,
                  style: TextStyle(
                    fontFamily: 'Montserrat',
                    fontSize: 15,
                    height: 1.25,
                    fontWeight: FontWeight.w700,
                    color: forest,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  milestone.title,
                  style: const TextStyle(
                    fontFamily: 'Montserrat',
                    fontSize: 14,
                    height: 1.3,
                    fontWeight: FontWeight.w500,
                    color: forest,
                  ),
                ),
              ],
            ),
          ),
          if (active)
            const Text(
              'IN PROGRESS',
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 8,
                letterSpacing: 0.6,
                fontWeight: FontWeight.w700,
                color: green,
              ),
            ),
        ],
      ),
    );
  }
}

class _JourneyMilestone {
  final String range;
  final String title;
  final bool completed;
  final bool current;

  const _JourneyMilestone({
    required this.range,
    required this.title,
    required this.completed,
    this.current = false,
  });
}
