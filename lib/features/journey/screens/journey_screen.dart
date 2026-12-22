
import 'package:flutter/material.dart';

class JourneyScreen extends StatefulWidget {
  const JourneyScreen({super.key});

  @override
  State<JourneyScreen> createState() => _JourneyScreenState();
}

class _JourneyScreenState extends State<JourneyScreen> {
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
  static const Color sageTint = Color(0xFFD7E9BE);
  static const Color forestInk = Color(0xFF121F05);
  static const Color moss = Color(0xFF546342);
  static const Color warmStone = Color(0xFFE5E2DA);
  static const Color warmPaper = Color(0xFFFEFCF8);
static const Color programmeGreen = Color(0xFF303E20);
  static const int currentDay = 24;
  static const int totalDays = 90;

  static const List<_JourneyStage> stages = [
    _JourneyStage(1, 'Belief', 'Days 1–10'),
    _JourneyStage(2, 'Optimism', 'Days 11–20'),
    _JourneyStage(3, 'Hopefulness', 'Days 21–30'),
    _JourneyStage(4, 'Enthusiasm', 'Days 31–40'),
    _JourneyStage(5, 'Passion', 'Days 41–50'),
    _JourneyStage(6, 'Joy', 'Days 51–60'),
    _JourneyStage(7, 'Contentment', 'Days 61–70'),
    _JourneyStage(8, 'Eagerness', 'Days 71–80'),
    _JourneyStage(9, 'Freedom', 'Days 81–90'),
  ];


@override
Widget build(BuildContext context) {
  return Stack(
    children: [
      Positioned.fill(
        child: Image.asset(
          'assets/images/bgjourney.png',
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
                        _buildProgressSummary(),
                        const SizedBox(height: 14),
                        _buildPathwayHeading(),
                        const SizedBox(height: 8),
                        _buildPathway(),
                        const SizedBox(height: 18),
                        _buildMotivation(),
                      ]),
                    ),
                  ),
                ],
              ),
            ),

            // Fixed header with independent fading elements.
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
                'Your 90-Day Journey',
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
        'Building quiet consistency through daily practice.',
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

Widget _buildProgressSummary() {
  final progress = currentDay / totalDays;
  final daysLeft = totalDays - currentDay;

  return Container(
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
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Text(
                            '${(progress * 100).round()}%',
                            style: const TextStyle(
                              fontFamily: 'MontserratNormal',
                              fontSize: 23,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFFF0FE7E),
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            'Overall progress',
                            style: TextStyle(
                              fontFamily: 'Montserrat',
                              fontSize: 11,
                               fontWeight: FontWeight.w600,
                              color: Color(0xFFF7FAF3),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      'Day $currentDay / $totalDays',
                      style: const TextStyle(
                        fontFamily: 'MontserratNormal',
                        fontSize: 11,
                        color: Color(0xFFF0FE7E),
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
               /* */ const SizedBox(height: 0),
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    '$daysLeft days left',
                    style: const TextStyle(
                      fontFamily: 'Montserrat',
                       fontWeight: FontWeight.w600,
                      fontSize: 10,
                      color: Color(0xFFF7FAF3),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 8,
                    backgroundColor: const Color(0xFF5A6552),
                    valueColor: const AlwaysStoppedAnimation(
                      Color(0xFFF0FE7E),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Every practice brings you closer to lasting balance.',
                  style: TextStyle(
                    fontFamily: 'Montserrat',
                    fontSize: 11,
                     fontWeight: FontWeight.w600,
                    color: Color(0xFFF7FAF3),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}


  Widget _buildPathwayHeading() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        const Expanded(
          child: Text(
            'Journey Pathway',
            style: TextStyle(
              fontFamily: 'AdobeSong',
              fontSize: 23,
              fontWeight: FontWeight.w700,
              color: forestInk,
            ),
          ),
        ),
        const Text(
          'Day 1 → Day 90',
          style: TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 11,
            color: moss,
          ),
        ),
      ],
    );
  }

  Widget _buildPathway() {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 16, 14, 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: warmStone),
      ),
      child: Column(
        children: List.generate(stages.length, (index) {
          final stage = stages[index];
          final completed = stage.number < 3;
          final current = stage.number == 3;

          return _buildStage(
            stage,
            completed: completed,
            current: current,
            isLast: index == stages.length - 1,
          );
        }),
      ),
    );
  }

  Widget _buildStage(
    _JourneyStage stage, {
    required bool completed,
    required bool current,
    required bool isLast,
  }) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 40,
            child: Column(
              children: [
                Container(
                  width: current ? 34 : 30,
                  height: current ? 34 : 30,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: completed
                        ? lightGreen
                        : current
                            ? forest
                            : warmPaper,
                    border: Border.all(
                      color: completed
                          ? lightGreen
                          : current
                              ? sageMist
                              : warmStone,
                      width: current ? 4 : 1.5,
                    ),
                  ),
                  child: Center(
                    child: completed
                        ? const Icon(
                            Icons.check_rounded,
                            size: 19,
                            color: forest,
                          )
                        : current
                            ? const Icon(
                                Icons.circle,
                                size: 11,
                                color: lightGreen,
                              )
                            : Text(
                                '${stage.number}',
                                style: const TextStyle(
                                  fontFamily: 'Montserrat',
                                  fontSize: 12,
                                  color: forestInk,
                                ),
                              ),
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      color: completed ? lightGreen : warmStone,
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: current
                ? _buildCurrentStage(stage)
                : _buildSimpleStage(
                    stage,
                    completed: completed,
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildSimpleStage(
    _JourneyStage stage, {
    required bool completed,
  }) {
    return Padding(
      padding: const EdgeInsets.only(
        left: 7,
        top: 5,
        bottom: 11,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'Stage ${stage.number}',
            style: TextStyle(
              fontFamily: 'Montserrat',
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: completed ? forestInk : moss,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              stage.title,
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 12,
                color: completed ? forestInk : moss,
              ),
            ),
          ),
          Text(
            stage.range,
            style: TextStyle(
              fontFamily: 'Montserrat',
              fontSize: 10,
              color: completed ? forest : moss,
              fontWeight: completed ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentStage(_JourneyStage stage) {
    return Container(
      margin: const EdgeInsets.only(
        left: 7,
        bottom: 11,
      ),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: sageMist,
        borderRadius: BorderRadius.circular(21),
        border: Border.all(color: lightGreen),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 110,
            width: double.infinity,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(
                  'assets/images/dashboard_background.png',
                  fit: BoxFit.cover,
                  alignment: const Alignment(0, -0.12),
                  errorBuilder: (context, error, stackTrace) {
                    return Container(color: sageTint);
                  },
                ),
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Color(0x88000000),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  left: 12,
                  bottom: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 11,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: warmPaper,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: lightGreen),
                    ),
                    child: const Text(
                      'Current · Day 24',
                      style: TextStyle(
                        fontFamily: 'Montserrat',
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: forest,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(13),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'Stage ${stage.number}',
                      style: const TextStyle(
                        fontFamily: 'Montserrat',
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: forest,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        stage.title,
                        style: const TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize: 12,
                          color: forest,
                        ),
                      ),
                    ),
                    Text(
                      stage.range,
                      style: const TextStyle(
                        fontFamily: 'Montserrat',
                        fontSize: 10,
                        color: forest,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  'Quiet momentum takes hold as your four daily pauses begin to feel natural.',
                  style: TextStyle(
                    fontFamily: 'Montserrat',
                    fontSize: 12,
                    height: 1.5,
                    color: forestInk,
                  ),
                ),
                const SizedBox(height: 7),
                const Text(
                  'Next: Stage 4 · Enthusiasm (Days 31–40)',
                  style: TextStyle(
                    fontFamily: 'Montserrat',
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: forest,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMotivation() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 15,
      ),
      decoration: BoxDecoration(
        color: warmPaper,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: warmStone),
      ),
      child: const Row(
        children: [
          Icon(
            Icons.spa_outlined,
            color: moss,
            size: 23,
          ),
          SizedBox(width: 13),
          Expanded(
            child: Text(
              'Consistency grows quietly. Return to your four daily moments whenever you can.',
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 12,
                height: 1.5,
                color: moss,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _JourneyStage {
  final int number;
  final String title;
  final String range;

  const _JourneyStage(
    this.number,
    this.title,
    this.range,
  );
}
