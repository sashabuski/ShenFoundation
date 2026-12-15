import 'package:flutter/material.dart';

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key});

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
  static const Color forest = Color(0xFF102D19);
  static const Color green = Color(0xFF5F7727);
  static const Color lime = Color(0xFFA3C77D);
  static const Color cream = Color(0xFFFFF8EC);
  static const Color muted = Color(0xFF626957);
  static const Color track = Color(0xFFECE5D5);

  int _selectedPeriod = 0;
  int _rangeOffset = 0;

  static const List<_PracticeConsistency> _consistency = [
    _PracticeConsistency(
      name: 'Morning',
      icon: Icons.wb_sunny_outlined,
      color: Color(0xFFD58B19),
      completed: 28,
    ),
    _PracticeConsistency(
      name: 'Midday',
      icon: Icons.air,
      color: forest,
      completed: 27,
    ),
    _PracticeConsistency(
      name: 'Afternoon',
      icon: Icons.spa_outlined,
      color: forest,
      completed: 26,
    ),
    _PracticeConsistency(
      name: 'Evening',
      icon: Icons.nightlight_outlined,
      color: forest,
      completed: 28,
    ),
  ];

  String get _rangeTitle {
    if (_selectedPeriod == 0) {
      return _rangeOffset == 0 ? '4 – 10 Jan' : '11 – 17 Jan';
    }
    if (_selectedPeriod == 1) {
      return _rangeOffset == 0 ? 'January' : 'February';
    }
    return _rangeOffset == 0 ? '2026' : '2025';
  }

  String get _periodHeading {
    if (_selectedPeriod == 0) return 'This Week';
    if (_selectedPeriod == 1) return 'This Month';
    return 'This Year';
  }

  List<String> get _chartLabels {
    if (_selectedPeriod == 0) {
      return const ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    }
    if (_selectedPeriod == 1) {
      return const ['W1', 'W2', 'W3', 'W4'];
    }
    return const ['Jan', 'Apr', 'Jul', 'Oct'];
  }

  List<double> get _chartValues {
    if (_selectedPeriod == 0) {
      return const [0.62, 0.82, 0.95, 0.76, 1.0, 0.0, 0.0];
    }
    if (_selectedPeriod == 1) {
      return const [0.82, 0.92, 0.74, 0.88];
    }
    return const [0.70, 0.86, 0.78, 0.92];
  }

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
              padding: const EdgeInsets.fromLTRB(24, 18, 24, 28),
              sliver: SliverList(
                delegate: SliverChildListDelegate(
                  [
                    const Text(
                      'Your Progress',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'AdobeSong',
                        fontSize: 34,
                        height: 1.1,
                        fontWeight: FontWeight.w700,
                        color: forest,
                      ),
                    ),
                    const SizedBox(height: 22),
                    _buildPeriodSelector(),
                    const SizedBox(height: 24),
                    _buildActivitySection(),
                    const SizedBox(height: 30),
                    _buildConsistencySection(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPeriodSelector() {
    const labels = ['Week', 'Month', 'Year'];

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFF0EBDD),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: List.generate(labels.length, (index) {
          final selected = _selectedPeriod == index;

          return Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _selectedPeriod = index;
                  _rangeOffset = 0;
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeInOut,
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: selected ? green : Colors.transparent,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: selected
                      ? [
                          BoxShadow(
                            color: green.withOpacity(0.20),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ]
                      : null,
                ),
                child: Text(
                  labels[index],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Montserrat',
                    fontSize: 13,
                    fontWeight:
                        selected ? FontWeight.w700 : FontWeight.w600,
                    color: selected ? Colors.white : forest,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildActivitySection() {
    final values = _chartValues;
    final labels = _chartLabels;
    final maxBarHeight = _selectedPeriod == 0 ? 76.0 : 82.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _periodHeading,
                    style: const TextStyle(
                      fontFamily: 'Montserrat',
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: forest,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    _rangeTitle,
                    style: const TextStyle(
                      fontFamily: 'Montserrat',
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: forest,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: () {
                setState(() {
                  _rangeOffset = _rangeOffset == 0 ? 1 : 0;
                });
              },
              icon: const Icon(
                Icons.arrow_forward_rounded,
                color: forest,
                size: 25,
              ),
              visualDensity: VisualDensity.compact,
              tooltip: 'Change date range',
            ),
          ],
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: maxBarHeight + 28,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(values.length, (index) {
              final value = values[index];
              final completed = value > 0;

              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      SizedBox(
                        height: maxBarHeight,
                        child: Align(
                          alignment: Alignment.bottomCenter,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 350),
                            curve: Curves.easeOutCubic,
                            width: double.infinity,
                            height: completed
                                ? 24 + (maxBarHeight - 24) * value
                                : maxBarHeight * 0.82,
                            decoration: BoxDecoration(
                              color: completed
                                  ? null
                                  : const Color(0xFFF0EBDD),
                              gradient: completed
                                  ? const LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        Color(0xFFA3C77D),
                                        Color(0xFF78A33A),
                                      ],
                                    )
                                  : null,
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: completed
                                ? const Align(
                                    alignment: Alignment.bottomCenter,
                                    child: Padding(
                                      padding: EdgeInsets.only(bottom: 7),
                                      child: Icon(
                                        Icons.check_rounded,
                                        color: Colors.white,
                                        size: 19,
                                      ),
                                    ),
                                  )
                                : null,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        labels[index],
                        style: const TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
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
      ],
    );
  }

  Widget _buildConsistencySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Practice Consistency',
                    style: TextStyle(
                      fontFamily: 'Montserrat',
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: forest,
                    ),
                  ),
                  SizedBox(height: 3),
                  Text(
                    'Past 30 Days',
                    style: TextStyle(
                      fontFamily: 'Montserrat',
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: forest,
                    ),
                  ),
                ],
              ),
            ),
            _buildConsistencyRing(),
          ],
        ),
        const SizedBox(height: 12),
        ..._consistency.map(_buildConsistencyRow),
      ],
    );
  }

  Widget _buildConsistencyRing() {
    return SizedBox(
      width: 76,
      height: 76,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox.expand(
            child: CircularProgressIndicator(
              value: 0.92,
              strokeWidth: 6,
              strokeCap: StrokeCap.round,
              backgroundColor: track,
              valueColor: const AlwaysStoppedAnimation<Color>(green),
            ),
          ),
          const Text(
            '92%',
            style: TextStyle(
              fontFamily: 'Montserrat',
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: forest,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConsistencyRow(_PracticeConsistency item) {
    final fraction = item.completed / 30;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          SizedBox(
            width: 34,
            child: Icon(
              item.icon,
              color: item.color,
              size: 27,
            ),
          ),
          const SizedBox(width: 9),
          SizedBox(
            width: 94,
            child: Text(
              item.name,
              style: const TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: forest,
              ),
            ),
          ),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Stack(
                children: [
                  Container(
                    height: 10,
                    color: track,
                  ),
                  FractionallySizedBox(
                    widthFactor: fraction,
                    child: Container(
                      height: 10,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Color(0xFFB9D85B),
                            Color(0xFF789D36),
                          ],
                        ),
                        borderRadius: BorderRadius.all(
                          Radius.circular(20),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 48,
            child: Text(
              '${item.completed}/30',
              textAlign: TextAlign.end,
              style: const TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: forest,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PracticeConsistency {
  final String name;
  final IconData icon;
  final Color color;
  final int completed;

  const _PracticeConsistency({
    required this.name,
    required this.icon,
    required this.color,
    required this.completed,
  });
}
