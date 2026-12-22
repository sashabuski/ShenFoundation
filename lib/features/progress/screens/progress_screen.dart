import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'dart:ui' as ui;
import 'package:flutter_svg/flutter_svg.dart';
import 'package:firebase_auth/firebase_auth.dart';
class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key});

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {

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
  static const Color lime = Color(0xFFA3C87E);
  static const Color cream = Color(0xFFF5F2E9);
  static const Color paper = Color(0xFFFEFCF8);
  static const Color muted = Color(0xFF546342);
  static const Color line = Color(0xFFE2E4D7);
  static const Color track = Color(0xFFE5E2DA);
  static const Color programmeGreen = Color(0xFF334422);
  static const Color brightLime = Color(0xFFF0FE7E);
  static const Color LimeRing = Color(0xFFA3C87E);
  

  int _period = 1;
  int _practiceTime = 0;
  int _calendarOffset = 0;

  static const _practiceNames = ['Sunrise', 'Midday', 'Afternoon', 'Sunset'];
  static const _practiceIcons = [
    Icons.wb_twilight_rounded,
    Icons.wb_sunny_outlined,
    Icons.wb_cloudy_outlined,
    Icons.nights_stay_outlined,
  ];

  String get _periodSummary => const [
    '22 / 25 today',
    '22 / 25 this week',
    '75 / 93 this month',
    '75 / 100 this year',
  ][_period];
@override
Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: cream,
    body: Stack(
      children: [
        Positioned.fill(
          child: Image.asset(
            'assets/images/bgprog.png',
            fit: BoxFit.cover,
            alignment: Alignment.center,
          ),
        ),
        Positioned.fill(
          child: Container(
            color: cream.withOpacity(0.12),
          ),
        ),
        SafeArea(
          bottom: false,
          child: Stack(
            children: [
              // The scroll view fills the page so cards can pass behind the header.
              Positioned.fill(
                child: CustomScrollView(
                  controller: _scrollController,
                  physics: const BouncingScrollPhysics(),
                  slivers: [
                    SliverPadding(
                      // Keeps the first card below the header at the top of the page.
                      padding: const EdgeInsets.fromLTRB(20, 88, 20, 28),
                      sliver: SliverList(
                        delegate: SliverChildListDelegate([
                          const SizedBox(height: 9.5),
                          _summaryCard(),
                          const SizedBox(height: 14),
                          _sectionHeading(
                            'Practice History',
                            trailing: _periodSummary,
                          ),
                          const SizedBox(height: 8),
                          _periodSelector(),
                          const SizedBox(height: 10),
                          _historyChart(),
                          const SizedBox(height: 14),
                          _sectionHeading('By Practice Time'),
                          const SizedBox(height: 8),
                          _practiceBreakdown(),
                          const SizedBox(height: 14),
                          _sectionHeading(
                            'Completion Timing',
                            trailingWidget: _averageChip(),
                          ),
                          const SizedBox(height: 8),
                          _timingCard(),
                          const SizedBox(height: 14),
                          _calendarHeading(),
                          const SizedBox(height: 8),
                          _calendarCard(),
                          const SizedBox(height: 18),
                          _programmeCard(),
                        ]),
                      ),
                    ),
                  ],
                ),
              ),

              // Header stays in place while each element fades independently.
              Positioned(
                top: 12,
                left: 20,
                right: 20,
                child: AnimatedBuilder(
                  animation: _scrollController,
                  builder: (context, child) {
                    // Rebuild _header() as the scroll offset changes so each
                    // element can calculate its own opacity.
                    return _header();
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

  Widget _header() {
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
            //padding: const EdgeInsets.all(3),
            decoration: const BoxDecoration(
              color: Color.fromARGB(0, 229, 247, 204),
              //borderRadius: BorderRadius.circular(9),
              //border: Border.all(color: Color(0xFFD4E0C5)),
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
                    color: muted,
                  ),
                ),
              ),
              const SizedBox(height: 3),
              fadingElement(
                28,
                const Text(
                  'Your Progress',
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
              ),
              const SizedBox(height: 5),
              fadingElement(
                10,
                const Row(
                  children: [
                    Text(
                      'Steady presence across every season',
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
              ),
            ],
          ),
        ),
      ],
    );
  }
  
  
Widget _summaryCard() {
  const metrics = [
    ('75', 'Completed'),
    ('81%', 'Overall rate'),
    ('6 days', 'Current streak'),
  ];

  return Container(
    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(19),
      image: const DecorationImage(
        image: AssetImage('assets/images/bgbutton.png'),
        fit: BoxFit.fill,
      ),
      boxShadow: [
        BoxShadow(
          color: forest.withOpacity(0.10),
          blurRadius: 15,
          offset: const Offset(0, 5),
        ),
      ],
    ),
    child: Row(
      children: List.generate(metrics.length, (i) {
        return Expanded(
          child: Stack(
            alignment: Alignment.center,
            children: [
              Transform.translate(
                offset: const Offset(0, -3),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      metrics[i].$1,
                      style: const TextStyle(
                        fontFamily: 'AdobeSong',
                        fontSize: 27,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFFFDF9E5),
                        shadows: [
                          Shadow(
                            color: Color(0x99000000),
                            blurRadius: 5,
                            offset: Offset(0, 0.5),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 0),
                    Text(
                      metrics[i].$2,
                      style: const TextStyle(
                        fontFamily: 'MontserratNormal',
                        fontSize: 10,
                        color: Color(0xFFFDF9E5),
                        shadows: [
                          Shadow(
                            color: Color(0x99000000),
                            blurRadius: 5,
                            offset: Offset(0, 0.5),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              if (i != 0)
                Positioned(
                  left: 0,
                  child: Container(
                    width: 1,
                    height: 27,
                    color: line,
                  ),
                ),
            ],
          ),
        );
      }),
    ),
  );
}

  Widget _sectionHeading(String title, {String? trailing, Widget? trailingWidget}) {
    return Row(
      children: [
        Expanded(child: Text(title, style: const TextStyle(
          fontFamily: 'AdobeSong', fontSize: 19,
          fontWeight: FontWeight.w700, color: forest,
        ))),
        if (trailingWidget != null) trailingWidget,
        if (trailing != null) Text(trailing, style: const TextStyle(
          fontFamily: 'Montserrat', fontSize: 10,
          fontWeight: FontWeight.w500, color: muted,
        )),
      ],
    );
  }

  Widget _periodSelector() {
    const labels = ['Daily', 'Weekly', 'Monthly', 'Yearly'];
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: paper, borderRadius: BorderRadius.circular(25),
        border: Border.all(color: line),
      ),
      child: Row(
        children: List.generate(labels.length, (i) {
          final selected = _period == i;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _period = i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: selected ? forest : Colors.transparent,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Text(labels[i], textAlign: TextAlign.center,
                  style: TextStyle(fontFamily: 'Montserrat', fontSize: 10,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w700,
                    color: selected ? Colors.white : forest)),
              ),
            ),
          );
        }),
      ),
    );
  }

Widget _historyChart() {
  final values = _period == 0
      ? [0.45, 0.75, 0.55, 0.85, 0.35, 0.9, 0.25]
      : _period == 1
          ? [0.8, 0.58, 0.8, 0.8, 0.4, 0.8, 0.2]
          : _period == 2
              ? [0.72, 0.88, 0.65, 0.82]
              : [0.65, 0.78, 0.86, 0.92];

  final labels = _period <= 1
      ? const ['Fri', 'Sat', 'Sun', 'Mon', 'Tue', 'Wed', 'Today']
      : _period == 2
          ? const ['W1', 'W2', 'W3', 'W4']
          : const ['Jan', 'Apr', 'Jul', 'Oct'];

  final counts = _period <= 1
      ? const [4, 3, 4, 4, 2, 4, 1]
      : _period == 2
          ? const [18, 21, 17, 19]
          : const [55, 62, 70, 75];

  return _surface(
    padding: const EdgeInsets.fromLTRB(15, 18, 15, 13),
    child: SizedBox(
      height: 146,
      child: Column(
        children: [
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(values.length, (i) {
                final today = i == values.length - 1;
                final completedAll = counts[i] == 4;

                return Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        '${counts[i]}',
                        style: const TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize: 10,
                          color: forest,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Expanded(
                        child: Align(
                          alignment: Alignment.bottomCenter,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            width: 42,
                            height: 102 * values[i],
                            decoration: BoxDecoration(
                              color: today
                                  ? forest
                                  : (i == 1 || i == 4
                                      ? const Color(0xFFD7E9BE)
                                      : LimeRing),
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(8),
                              ),
                              boxShadow: completedAll
                                  ? [
                                      BoxShadow(
                                        color: LimeRing
                                            .withOpacity(0.85),
                                        blurRadius: 0,
                                        spreadRadius: 0,
                                      ),
                                      BoxShadow(
                                        color: LimeRing
                                            .withOpacity(0.65),
                                        blurRadius: 0,
                                        spreadRadius: 0,
                                      ),
                                    ]
                                  : [],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        labels[i],
                        style: TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize: 9,
                          fontWeight: today
                              ? FontWeight.w900
                              : FontWeight.w700,
                          color: forest,
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 2),
          const Divider(height: 1, color: line),
        ],
      ),
    ),
  );
}

  Widget _practiceBreakdown() {
    const completed = [22, 19, 17, 17];
    const totals = [24, 23, 23, 23];
    const percentages = [92, 83, 74, 74];
    return _surface(
      padding: const EdgeInsets.fromLTRB(15, 14, 15, 14),
      child: Column(
        children: List.generate(4, (i) {
          final fraction = completed[i] / totals[i];
          return Padding(
            padding: EdgeInsets.only(bottom: i == 3 ? 0 : 13),
            child: Column(children: [
              Row(children: [
                Icon(_practiceIcons[i], size: 18, color: forest),
                const SizedBox(width: 9),
                Expanded(child: Text(_practiceNames[i], style: const TextStyle(
                  fontFamily: 'Montserrat', fontSize: 13,
                  fontWeight: FontWeight.w700, color: forest,
                ))),
                Text('${completed[i]} / ${totals[i]}  ',
                  style: const TextStyle(fontFamily: 'Montserrat',
                    fontSize: 10, color: muted)),
                Text('${percentages[i]}%', style: const TextStyle(
                  fontFamily: 'Montserrat', fontSize: 10,
                  fontWeight: FontWeight.w600, color: forest)),
              ]),
              const SizedBox(height: 6),
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: LinearProgressIndicator(
                  value: fraction, minHeight: 5,
                  backgroundColor: track,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    i == 0 ? lime : (i == 1 ? forest : muted)),
                ),
              ),
            ]),
          );
        }),
      ),
    );
  }

  Widget _averageChip() => Container(
    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
    decoration: BoxDecoration(
      color: const Color(0xFFE5F7CC), borderRadius: BorderRadius.circular(15)),
    child: const Text('Avg 5:55 AM', style: TextStyle(
      fontFamily: 'Montserrat', fontSize: 10, color: forest)),
  );

  Widget _timingCard() {
    const times = ['Sunrise', 'Midday', 'Afternoon', 'Sunset'];
    return _surface(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 15),
      child: Column(children: [
        Container(
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            border: Border.all(color: line), borderRadius: BorderRadius.circular(22)),
          child: Row(
            children: List.generate(4, (i) {
              final selected = _practiceTime == i;
              return Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _practiceTime = i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    padding: const EdgeInsets.symmetric(vertical: 7),
                    decoration: BoxDecoration(
                      color: selected ? forest : Colors.transparent,
                      borderRadius: BorderRadius.circular(18)),
                    child: Text(times[i], textAlign: TextAlign.center,
                      style: TextStyle(fontFamily: 'Montserrat', fontSize: 9,
                        fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                        color: selected ? Colors.white : forest)),
                  ),
                ),
              );
            }),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 102,
          width: double.infinity,
          child: CustomPaint(painter: _TimingCurvePainter()),
        ),
        const SizedBox(height: 8),
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('5 AM', style: _smallLabel),
            Text('9 AM', style: _smallLabel),
            Text('1 PM', style: _smallLabel),
            Text('5 PM', style: _smallLabel),
            Text('11 PM', style: _smallLabel),
          ],
        ),
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 10),
          child: Divider(height: 1, color: line),
        ),
        const Row(
          children: [
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('MOST OFTEN', style: _smallLabel),
                SizedBox(height: 4),
                Text('5:30 – 6:15 AM (64%)', style: _detailLabel),
              ])),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('AVAILABLE WINDOW', style: _smallLabel),
                SizedBox(height: 4),
                Text('5:00 AM – 11:00 AM', style: _detailLabel),
              ])),
          ],
        ),
      ]),
    );
  }

  static const _smallLabel = TextStyle(
    fontFamily: 'Montserrat', fontSize: 9, color: muted);
  static const _detailLabel = TextStyle(
    fontFamily: 'Montserrat', fontSize: 10,
    fontWeight: FontWeight.w600, color: forest);

  Widget _calendarHeading() {
    const months = ['November 2026', 'December 2026', 'January 2027'];
    return Row(children: [
      Expanded(child: Text(
        months[(_calendarOffset + 1).clamp(0, 2)],
        style: const TextStyle(fontFamily: 'AdobeSong', fontSize: 19,
          fontWeight: FontWeight.w700, color: forest))),
      const Row(children: [
        _LegendDot(color: lime, label: '4/4'),
        SizedBox(width: 9),
        _LegendDot(color: Color(0xFFD7E9BE), label: '1–3'),
        SizedBox(width: 9),
        _LegendDot(color: track, label: '0'),
      ]),
    ]);
  }

Widget _calendarCard() {
  const dayLabels = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

  const days = [
    30, 1, 2, 3, 4, 5, 6,
    7, 8, 9, 10, 11, 12, 13,
    14, 15, 16, 17, 18, 19, 20,
  ];

  const completion = [
    4, 4, 2, 4, 0, 3, 4,
    4, 2, 4, 0, 4, 2, 3,
    4, 2, 4, 4, 0, 0, 0,
  ];

  return _surface(
    padding: const EdgeInsets.fromLTRB(13, 18, 13, 18),
    child: Column(
      children: [
        Row(
          children: dayLabels.map((d) => Expanded(
            child: Center(
              child: Text(
                d,
                style: const TextStyle(
                  fontFamily: 'Montserrat',
                  fontSize: 9,
                  color: muted,
                ),
              ),
            ),
          )).toList(),
        ),

        const SizedBox(height: 10),

        ...List.generate(3, (row) => Padding(
          padding: EdgeInsets.only(
            bottom: row == 2 ? 0 : 6,
          ),
          child: Row(
            children: List.generate(7, (col) {
              final index = row * 7 + col;
              final count = completion[index];
              final selected = days[index] == 17 && row == 2;
              final isOutside = index == 0;

              final bg = selected
                  ? forest
                  : count == 0
                      ? track
                      : count == 4
                          ? lime
                          : const Color(0xFFE5F7CC);

              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3),
                  child: Container(
                    height: 27,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: bg,
                       borderRadius: BorderRadius.circular(7),
                      border: count > 0 && count < 4
                          ? Border.all(color: lime)
                          : null,
                     /* boxShadow: count == 4
                          ? [
                              BoxShadow(
                                color: const Color(0xFFA3C87E)
                                    .withOpacity(0.95),
                                blurRadius: 5,
                                spreadRadius: 1,
                              ),
                              BoxShadow(
                                color: const Color(0xFFB9E58F)
                                    .withOpacity(0.8),
                                blurRadius: 5,
                                spreadRadius: 1,
                              ),
                            ] 
                          :[],*/
                    ),
                    child: Text(
                      '${days[index]}',
                      style: TextStyle(
                        fontFamily: 'Montserrat',
                        fontSize: 10,
                        fontWeight: selected
                            ? FontWeight.w700
                            : FontWeight.w500,
                        color: selected
                            ? Colors.white
                            : (isOutside ? muted : forest),
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        )),
      ],
    ),
  );
}


int _selectedIndex = 0;
  Widget _programmeCard() {
  const int currentDay = 24;
  const double progress = currentDay / 100;

  return InkWell(
    onTap: () => setState(() => _selectedIndex = 3),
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
            // Full-card Seigaiha background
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
              padding: EdgeInsets.fromLTRB(13, 13, 13, 13),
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
                  SizedBox(height: 9),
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
                  SizedBox(height: 7),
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

  Widget _surface({required Widget child, EdgeInsets padding = EdgeInsets.zero}) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: paper,
        borderRadius: BorderRadius.circular(23),
        border: Border.all(color: line),
      ),
      child: child,
    );
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;
  const _LegendDot({required this.color, required this.label});

  @override
  Widget build(BuildContext context) => Row(children: [
    Container(width: 9, height: 9,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle,
        border: Border.all(color: color == const Color(0xFFE5E2DA)
          ? const Color(0xFFCFD2C6) : Colors.transparent))),
    const SizedBox(width: 3),
    Text(label, style: const TextStyle(
      fontFamily: 'Montserrat', fontSize: 9, color: Color(0xFF546342))),
  ]);
}

class _TimingCurvePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final left = 5.0;
    final right = size.width - 4;
    final baseline = size.height - 12;
    final peakX = size.width * .075;
    final peakY = 18.0;

    final path = Path()
      ..moveTo(left, baseline)
      ..cubicTo(size.width * .025, baseline - 8, peakX - 8, peakY + 22, peakX, peakY)
      ..cubicTo(size.width * .13, peakY + 2, size.width * .17, baseline - 4, size.width * .27, baseline - 12)
      ..cubicTo(size.width * .37, baseline - 2, size.width * .40, baseline, right, baseline);

    final fill = Path.from(path)
      ..lineTo(right, baseline)
      ..lineTo(left, baseline)
      ..close();
    canvas.drawPath(fill, Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter, end: Alignment.bottomCenter,
        colors: [Color(0x55A3C87E), Color(0x00A3C87E)],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height)));

    canvas.drawPath(path, Paint()
      ..color = const Color(0xFF303E20)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round);

    final dash = Paint()
      ..color = const Color(0xFF303E20)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;
    double y = peakY + 5;
    while (y < baseline) {
      canvas.drawLine(Offset(peakX, y), Offset(peakX, math.min(y + 4, baseline)), dash);
      y += 7;
    }

    canvas.drawCircle(Offset(peakX, peakY), 5.5,
      Paint()..color = const Color(0xFFA3C87E)..style = PaintingStyle.fill);
    canvas.drawCircle(Offset(peakX, peakY), 3,
      Paint()..color = const Color(0xFF303E20)..style = PaintingStyle.fill);

    final pill = RRect.fromRectAndRadius(
      Rect.fromLTWH(peakX + 12, peakY - 12, 76, 22),
      const Radius.circular(12));
    canvas.drawRRect(pill, Paint()..color = const Color(0xFF303E20));
    final textPainter = TextPainter(
      text: const TextSpan(text: '5:55 AM avg', style: TextStyle(
        fontFamily: 'Montserrat', fontSize: 9,
        fontWeight: FontWeight.w600, color: Colors.white)),
      textDirection: TextDirection.ltr,
    )..layout();
    textPainter.paint(canvas, Offset(peakX + 18, peakY - 6));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
