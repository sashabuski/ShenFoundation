import 'dart:math' as math;
import 'package:flutter/material.dart';

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key});

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
  static const Color forest = Color(0xFF303E20);
  static const Color lime = Color(0xFFA3C87E);
  static const Color cream = Color(0xFFF5F2E9);
  static const Color paper = Color(0xFFFEFCF8);
  static const Color muted = Color(0xFF546342);
  static const Color line = Color(0xFFE2E4D7);
  static const Color track = Color(0xFFE5E2DA);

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

  String get _periodSummary => const ['22 / 25 this week', '75 / 93 this month', '75 / 100 this year'][_period];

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
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  _header(),
                  const SizedBox(height: 20),
                  _summaryCard(),
                  const SizedBox(height: 24),
                  _sectionHeading('Practice History', trailing: _periodSummary),
                  const SizedBox(height: 12),
                  _periodSelector(),
                  const SizedBox(height: 12),
                  _historyChart(),
                  const SizedBox(height: 24),
                  _sectionHeading('By Practice Time'),
                  const SizedBox(height: 12),
                  _practiceBreakdown(),
                  const SizedBox(height: 24),
                  _sectionHeading(
                    'Completion Timing',
                    trailingWidget: _averageChip(),
                  ),
                  const SizedBox(height: 12),
                  _timingCard(),
                  const SizedBox(height: 24),
                  _calendarHeading(),
                  const SizedBox(height: 12),
                  _calendarCard(),
                  const SizedBox(height: 18),
                  _programmeCard(),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _header() {
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: lime,
            borderRadius: BorderRadius.circular(12),
          ),
          clipBehavior: Clip.antiAlias,
          child: Image.asset(
            'assets/images/dash_logo.png',
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) => const Icon(
              Icons.spa_outlined, color: forest, size: 29,
            ),
          ),
        ),
        const SizedBox(width: 13),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('4TIMES4HEALTH', style: TextStyle(
                fontFamily: 'Montserrat', fontSize: 10,
                letterSpacing: 1, fontWeight: FontWeight.w600, color: muted,
              )),
              SizedBox(height: 3),
              Text('Your Progress', style: TextStyle(
                fontFamily: 'AdobeSong', fontSize: 29,
                fontWeight: FontWeight.w700, color: forest,
              )),
              SizedBox(height: 2),
              Text('Steady presence across every season.',
                style: TextStyle(fontFamily: 'Montserrat',
                  fontSize: 11, color: muted)),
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
    return _surface(
      padding: const EdgeInsets.symmetric(vertical: 17, horizontal: 8),
      child: Row(
        children: List.generate(metrics.length, (i) {
          return Expanded(
            child: Container(
              decoration: BoxDecoration(
                border: i == 0 ? null : const Border(
                  left: BorderSide(color: line),
                ),
              ),
              child: Column(children: [
                Text(metrics[i].$1, style: const TextStyle(
                  fontFamily: 'AdobeSong', fontSize: 23,
                  fontWeight: FontWeight.w700, color: forest,
                )),
                const SizedBox(height: 5),
                Text(metrics[i].$2, style: const TextStyle(
                  fontFamily: 'Montserrat', fontSize: 10, color: muted,
                )),
              ]),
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
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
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
        : _period == 2 ? const [18, 21, 17, 19] : const [55, 62, 70, 75];

    return _surface(
      padding: const EdgeInsets.fromLTRB(15, 18, 15, 13),
      child: SizedBox(
        height: 156,
        child: Column(
          children: [
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: List.generate(values.length, (i) {
                  final today = i == values.length - 1;
                  return Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text('${counts[i]}', style: const TextStyle(
                          fontFamily: 'Montserrat', fontSize: 10, color: forest)),
                        const SizedBox(height: 5),
                        Expanded(
                          child: Align(
                            alignment: Alignment.bottomCenter,
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              width: 23,
                              height: 102 * values[i],
                              decoration: BoxDecoration(
                                color: today ? forest :
                                  (i == 1 || i == 4 ? const Color(0xFFD7E9BE) : lime),
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(8)),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(labels[i], style: TextStyle(
                          fontFamily: 'Montserrat', fontSize: 9,
                          fontWeight: today ? FontWeight.w700 : FontWeight.w500,
                          color: forest)),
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
          height: 132,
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
      padding: const EdgeInsets.fromLTRB(13, 13, 13, 14),
      child: Column(children: [
        Row(children: dayLabels.map((d) => Expanded(
          child: Center(child: Text(d, style: const TextStyle(
            fontFamily: 'Montserrat', fontSize: 9, color: muted))),
        )).toList()),
        const SizedBox(height: 10),
        ...List.generate(3, (row) => Padding(
          padding: EdgeInsets.only(bottom: row == 2 ? 0 : 5),
          child: Row(children: List.generate(7, (col) {
            final index = row * 7 + col;
            final count = completion[index];
            final selected = days[index] == 17 && row == 2;
            final isOutside = index == 0;
            final bg = selected ? forest :
              count == 0 ? track :
              count == 4 ? lime : const Color(0xFFE5F7CC);
            return Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2),
                child: Container(
                  height: 25,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: bg, borderRadius: BorderRadius.circular(16),
                    border: count > 0 && count < 4
                      ? Border.all(color: lime) : null),
                  child: Text('${days[index]}', style: TextStyle(
                    fontFamily: 'Montserrat', fontSize: 10,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    color: selected ? Colors.white : (isOutside ? forest : forest))),
                ),
              ),
            );
          })),
        )),
      ]),
    );
  }

  Widget _programmeCard() {
    return Material(
      color: forest,
      borderRadius: BorderRadius.circular(19),
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(19),
        child: Container(
          padding: const EdgeInsets.fromLTRB(15, 14, 15, 13),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(19),
            border: Border.all(color: const Color(0xFF42552C)),
          ),
          child: Column(children: [
            Row(children: [
              const Icon(Icons.spa_outlined, color: lime, size: 19),
              const SizedBox(width: 9),
              const Expanded(child: Text('100-Day Programme', style: TextStyle(
                fontFamily: 'Montserrat', fontSize: 13,
                fontWeight: FontWeight.w700, color: Colors.white))),
              const Text('Day 24 / 100', style: TextStyle(
                fontFamily: 'Montserrat', fontSize: 10, color: Colors.white)),
              const SizedBox(width: 4),
              const Icon(Icons.chevron_right_rounded,
                color: Colors.white, size: 18),
            ]),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: const LinearProgressIndicator(
                value: .81, minHeight: 5,
                backgroundColor: Color(0xFF536047),
                valueColor: AlwaysStoppedAnimation<Color>(lime),
              ),
            ),
            const SizedBox(height: 8),
            const Row(children: [
              Expanded(child: Text('Started Nov 24 · 75 of 93 completed',
                style: TextStyle(fontFamily: 'Montserrat',
                  fontSize: 9, color: Color(0xFFE1E8D8)))),
              Text('81%', style: TextStyle(fontFamily: 'Montserrat',
                fontSize: 9, color: Colors.white)),
            ]),
          ]),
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
