import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
class PracticeScreen extends StatefulWidget {
  const PracticeScreen({super.key});

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen> {
  late final ScrollController _scrollController;

  static const Color forest = Color(0xFF303E20);
  static const Color green = Color(0xFF547A2B);
  static const Color lime = Color(0xFFA3C87E);
  static const Color cream = Color(0xFFF5F2E9);
  static const Color muted = Color(0xFF546342);
  static const Color line = Color(0xFFE2E4D7);
    static const Color _lime = Color(0xFFB4CE5D);

  static const List<_PracticeItem> practices = [
    _PracticeItem(title: 'Sunrise', subtitle: 'Morning Breath', time: '06:45',
      image: 'assets/images/dashboard_background.png', completed: true,
      duration: '10 min', level: 'Beginner',
      description: 'A gentle Qigong practice to awaken the body, activate circulation and set a positive tone for the day.',
      benefits: 'Encourages a calm start, gentle movement and an energised feeling throughout the morning.'),
    _PracticeItem(title: 'Midday', subtitle: 'Centering Flow', time: '12:15',
      image: 'assets/images/onboarding_1.png', completed: true,
      duration: '12 min', level: 'Beginner',
      description: 'A gentle midday practice to restore balance, release tension and refresh your energy.',
      benefits: 'Helps you pause, reconnect with your breathing and return to the day feeling centred.'),
    _PracticeItem(title: 'Afternoon', subtitle: 'Standing Breath', time: '15:30',
      image: 'assets/images/onboarding_2.png', completed: false,
      duration: '12 min', level: 'Beginner',
      description: 'A restorative Qigong practice to release accumulated tension and bring ease back into the body.',
      benefits: 'Supports relaxation, mindful movement and a renewed sense of focus.'),
    _PracticeItem(title: 'Sunset', subtitle: 'Evening Unwind', time: '18:15',
      image: 'assets/images/onboarding_3.png', completed: false,
      duration: '10 min', level: 'Beginner',
      description: 'A calming evening practice to slow down, soften the breath and prepare for rest.',
      benefits: 'Creates a gentle transition into the evening and encourages a more settled state of mind.'),
  ];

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

@override
Widget build(BuildContext context) {
  const completedCount = 2;
  const progress = completedCount / 4;

  return Scaffold(
    backgroundColor: cream,
    body: SafeArea(
      bottom: false,
      child: Stack(
        children: [
          // Full-screen background image
          Positioned.fill(
            child: Image.asset(
              'assets/images/bgprac.png',
              fit: BoxFit.cover,
              alignment: Alignment.center,
            ),
          ),

          // Scrollable page content
          Positioned.fill(
            child: CustomScrollView(
              controller: _scrollController,
              physics: const BouncingScrollPhysics(),
              
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 88, 20, 28),
                  
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      const SizedBox(height: 15),
                      Container(
                        padding: const EdgeInsets.fromLTRB(0, 11, 0, 15),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFEFCF8),
                          
                          borderRadius: BorderRadius.circular(25),
                          border: Border.all(color: line),
                        ),
                        child: Column(
                          children: [
                         Row(
  children: [
    Expanded(
      child: Transform.translate(
        offset: const Offset(20, 0),
        child: const Text(
          '2 of 4 practices completed',
          style: TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: forest,
          ),
        ),
      ),
    ),
    Transform.translate(
      offset: const Offset(-20, 1), // X = horizontal, Y = vertical
      child: Text(
        '${(progress * 100).round()}%',
        style: const TextStyle(
          fontFamily: 'Montserrat',
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: forest,
        ),
      ),
    ),
  ],
),
                            const SizedBox(height: 11),
                            Row(
                              children: List.generate(4, (index) {
                                final completed = index < completedCount;
                                final isNext = index == completedCount;
                                const labels = [
                                  'Sunrise',
                                  'Midday',
                                  'Afternoon',
                                  'Sunset',
                                ];

                                return Expanded(
                                  child: Column(
                                    children: [
                                     Row(
  children: [
    // Left connector or empty spacer
    Expanded(
      child: index > 0
          ? Container(
              height: 3,
              color: index <= completedCount
                  ? _lime
                  : const Color(0xFFE5E2DA),
            )
          : const SizedBox(),
    ),

    // Circle
    Container(
      width: 33,
      height: 37,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: completed
            ? _lime
            : isNext
                ? forest
                : Colors.white,
        border: Border.all(
          color: completed || isNext ? _lime : line,
          width: 1.5,
        ),
      ),
      child: completed
    ? const Icon(
        Icons.check_rounded,
        size: 20,
        color: forest,
      )
    : Padding(
        padding: const EdgeInsets.all(7),
        child: SvgPicture.asset(
          [
            'assets/images/sunrise.svg',
            'assets/images/midday.svg',
            'assets/images/afternoon.svg',
            'assets/images/sunset.svg',
          ][index],
          colorFilter: ColorFilter.mode(
            isNext ? _lime : muted,
            BlendMode.srcIn,
          ),
          fit: BoxFit.contain,
        ),
      ),
    ),

    // Right connector or empty spacer
    Expanded(
      child: index < 3
          ? Container(
              height: 3,
              color: index < completedCount
                  ? _lime
                  : const Color(0xFFE5E2DA),
            )
          : const SizedBox(),
    ),
  ],
),  
                                      const SizedBox(height: 4),
                                      Text(
                                        labels[index],
                                        style: TextStyle(
                                          fontFamily: 'Montserrat',
                                          fontSize: 10,
                                          fontWeight: isNext
                                              ? FontWeight.w700
                                              : FontWeight.w500,
                                          color: forest,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),
                      _PracticeCard(
                        item: practices[0],
                        isNext: false,
                        onTap: () => _openPractice(context, practices[0]),
                      ),
                      const SizedBox(height: 12),
                      _PracticeCard(
                        item: practices[1],
                        isNext: false,
                        onTap: () => _openPractice(context, practices[1]),
                      ),
                      const SizedBox(height: 12),
                      _PracticeCard(
                        item: practices[2],
                        isNext: true,
                        onTap: () => _openPractice(context, practices[2]),
                      ),
                      const SizedBox(height: 12),
                      _PracticeCard(
                        item: practices[3],
                        isNext: false,
                        onTap: () => _openPractice(context, practices[3]),
                      ),
                      const SizedBox(height: 20),
                      const Center(
                        child: Text(
                          'Completion is recorded from each practice session.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Montserrat',
                            fontSize: 11,
                            color: muted,
                          ),
                        ),
                      ),
                    ]),
                  ),
                ),
              ],
            ),
          ),

          // Fixed fading header
          Positioned(
            top: 12,
            left: 20,
            right: 20,
            child: AnimatedBuilder(
              animation: _scrollController,
              builder: (context, child) => _header(),
            ),
          ),
        ],
      ),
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
                  color: muted,
                ),
              ),
            ),
            const SizedBox(height: 3),
            fadingElement(
              28,
              const Text(
                'Your Practices',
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
            const SizedBox(height: 3.5),
            fadingElement(
              10,
              const Row(
                children: [
                  Text(
                    'Four quiet moments to anchor your day.',
                    style: TextStyle(
                      fontFamily: 'Montserrat',
                      fontSize: 11,
                      color: muted,
                    ),
                  ),
                  SizedBox(width: 7),
                  Text(
                    '·',
                    style: TextStyle(color: muted),
                  ),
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

  void _openPractice(BuildContext context, _PracticeItem item) {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => PracticeDetailScreen(item: item)));
  }
}

class _PracticeItem {
  final String title;
  final String subtitle;
  final String time;
  final String image;
  final bool completed;
  final String duration;
  final String level;
  final String description;
  final String benefits;

  const _PracticeItem({
    required this.title,
    required this.subtitle,
    required this.time,
    required this.image,
    required this.completed,
    required this.duration,
    required this.level,
    required this.description,
    required this.benefits,
  });
}

class _PracticeCard extends StatelessWidget {
  final _PracticeItem item;
  final VoidCallback onTap;
  final bool isNext;

  const _PracticeCard({
    required this.item,
    required this.onTap,
    required this.isNext,
  });

  static const Color forest = Color(0xFF303E20);

  @override
  Widget build(BuildContext context) {
    if (isNext) {
      return Material(
        color: const Color(0xFFFEFCF8),
        borderRadius: BorderRadius.circular(25),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(25),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              border: Border.all(color: forest, width: 2),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 100,
                  width: double.infinity,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(23)),
                        child: Image.asset(item.image, fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) =>
                            Container(color: const Color(0xFFE5E2DA))),
                      ),
                      Positioned(
                        top: 13, left: 13,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 13, vertical: 7),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFEFCF8),
                            borderRadius: BorderRadius.circular(25),
                            border: Border.all(color: const Color(0xFFA3C87E))),
                          child: const Row(mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.circle, size: 9, color: forest),
                              SizedBox(width: 6),
                              Text('Next Practice', style: TextStyle(
                                fontFamily: 'Montserrat', fontSize: 11,
                                fontWeight: FontWeight.w600, color: forest)),
                            ]),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(17, 14, 17, 15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        Expanded(child: Text(item.title, style: const TextStyle(
                          fontFamily: 'AdobeSong', fontSize: 25,
                          fontWeight: FontWeight.w700, color: forest))),
                        Text(item.time, style: const TextStyle(
                          fontFamily: 'Montserrat', fontSize: 12, color: forest)),
                      ]),
                      const SizedBox(height: 3),
                      Text('${item.subtitle} · ${item.duration} · Incomplete',
                        style: const TextStyle(fontFamily: 'Montserrat',
                          fontSize: 12, color: forest)),
                      const SizedBox(height: 14),
                      Container(
                        height: 48, width: double.infinity,
                        decoration: BoxDecoration(color: forest,
                          borderRadius: BorderRadius.circular(30)),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.play_arrow_outlined,
                              color: Colors.white, size: 23),
                            SizedBox(width: 8),
                            Text('Begin Practice', style: TextStyle(
                              fontFamily: 'Montserrat', fontSize: 14,
                              fontWeight: FontWeight.w700, color: Colors.white)),
                          ],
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

    return Material(
      color: const Color(0xFFFEFCF8),
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Container(
          height: 82,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: const Color(0xFFE2E4D7))),
          child: Row(children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(13),
              child: Image.asset(item.image, width: 64, height: 70,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  width: 64, height: 70,
                  color: const Color(0xFFE5E2DA))),
            ),
            const SizedBox(width: 13),
            Expanded(child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
               Row(
  children: [
    Flexible(
      child: Transform.translate(
        offset: const Offset(0, 0), // negative = up, positive = down
        child: Text(
          item.title,
          style: const TextStyle(
            fontFamily: 'AdobeSong',
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: forest,
          ),
        ),
      ),
    ),
    const SizedBox(width: 9),
    Text(
      item.time,
      style: const TextStyle(
        fontFamily: 'Montserrat',
        fontSize: 12,
        color: forest,
      ),
    ),
  ],
),
                const SizedBox(height: 0),
                Text('${item.subtitle} · ${item.duration}',
                  maxLines: 1, overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontFamily: 'Montserrat',
                    fontSize: 11, color: forest)),
              ],
            )),
            const SizedBox(width: 7),
            if (item.completed)
              Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9, vertical: 5),
                  decoration: BoxDecoration(
                    color: const Color(0xFFD2EA80),
                    borderRadius: BorderRadius.circular(20)),
                  child: const Row(children: [
                    Icon(Icons.check_circle, size: 14, color: forest),
                    SizedBox(width: 4),
                    Text('Done', style: TextStyle(fontFamily: 'Montserrat',
                      fontSize: 11, fontWeight: FontWeight.w600, color: forest)),
                  ]),
                ),
                const SizedBox(height: 5),
                const Text('Revisit >', style: TextStyle(
                  fontFamily: 'Montserrat', fontSize: 11,
                  fontWeight: FontWeight.w600, color: forest)),
              ])
            else
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 11, vertical: 7),
                decoration: BoxDecoration(
                  color: const Color(0xFFE5E2DA),
                  borderRadius: BorderRadius.circular(20)),
                child: const Text('Upcoming', style: TextStyle(
                  fontFamily: 'Montserrat', fontSize: 11, color: forest))),
            if (!item.completed) ...[
              const SizedBox(width: 5),
              const Icon(Icons.chevron_right_rounded,
                color: forest, size: 22),
            ],
          ]),
        ),
      ),
    );
  }
}

class PracticeDetailScreen extends StatefulWidget {
  final _PracticeItem item;

  const PracticeDetailScreen({
    super.key,
    required this.item,
  });

  @override
  State<PracticeDetailScreen> createState() => _PracticeDetailScreenState();
}

class _PracticeDetailScreenState extends State<PracticeDetailScreen> {
  static const Color forest = Color(0xFF102D19);
  static const Color green = Color(0xFF57951C);
  static const Color cream = Color(0xFFFFF8EC);
  static const Color muted = Color(0xFF626957);
  static const Color track = Color(0xFFE9E2D3);

  int _selectedTab = 0;
  bool _isFavourite = false;
  bool _isCompleted = false;

  @override
  Widget build(BuildContext context) {
    final item = widget.item;

    return Scaffold(
      backgroundColor: cream,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(item.title),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildVideoPreview(item),
                    const SizedBox(height: 16),
                    _buildTabs(),
                    const SizedBox(height: 20),
                    _buildTabContent(item),
                    const SizedBox(height: 20),
                    _buildCompletionButton(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(String title) {
    return SizedBox(
      height: 62,
      child: Row(
        children: [
          SizedBox(
            width: 58,
            child: IconButton(
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(
                Icons.arrow_back_rounded,
                color: forest,
                size: 28,
              ),
            ),
          ),
          Expanded(
            child: Text(
              '$title Practice',
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontFamily: 'AdobeSong',
                fontSize: 23,
                fontWeight: FontWeight.w700,
                color: forest,
              ),
            ),
          ),
          SizedBox(
            width: 58,
            child: IconButton(
              onPressed: () => setState(() => _isFavourite = !_isFavourite),
              icon: Icon(
                _isFavourite ? Icons.favorite : Icons.favorite_border,
                color: _isFavourite ? green : forest,
                size: 26,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVideoPreview(_PracticeItem item) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(19),
      child: AspectRatio(
        aspectRatio: 16 / 9,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              item.image,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) =>
                  Container(color: const Color(0xFFE6E9D9)),
            ),
            Container(
              color: forest.withOpacity(0.10),
            ),
            Center(
              child: Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.52),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.play_arrow_rounded,
                  color: Colors.white,
                  size: 43,
                ),
              ),
            ),
            Positioned(
              right: 12,
              bottom: 11,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 9,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.68),
                  borderRadius: BorderRadius.circular(7),
                ),
                child: Text(
                  item.duration,
                  style: const TextStyle(
                    fontFamily: 'Montserrat',
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabs() {
    const tabs = ['Practice', 'Details', 'Benefits'];

    return Row(
      children: List.generate(tabs.length, (index) {
        final selected = _selectedTab == index;

        return Expanded(
          child: GestureDetector(
            onTap: () => setState(() => _selectedTab = index),
            behavior: HitTestBehavior.opaque,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Text(
                    tabs[index],
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Montserrat',
                      fontSize: 13,
                      fontWeight:
                          selected ? FontWeight.w700 : FontWeight.w500,
                      color: selected ? forest : muted,
                    ),
                  ),
                ),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  height: 3,
                  decoration: BoxDecoration(
                    color: selected ? green : Colors.transparent,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildTabContent(_PracticeItem item) {
    if (_selectedTab == 1) {
      return _buildDetailsContent(item);
    }
    if (_selectedTab == 2) {
      return _buildBenefitsContent(item);
    }
    return _buildPracticeContent(item);
  }

  Widget _buildPracticeContent(_PracticeItem item) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          item.subtitle,
          style: const TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 19,
            height: 1.25,
            fontWeight: FontWeight.w700,
            color: forest,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          item.description,
          style: const TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 14,
            height: 1.5,
            color: forest,
          ),
        ),
        const SizedBox(height: 15),
        _buildMetadata(item),
      ],
    );
  }

  Widget _buildDetailsContent(_PracticeItem item) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'About this practice',
          style: TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 17,
            fontWeight: FontWeight.w700,
            color: forest,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          '${item.description} Follow the guided movements at a comfortable pace, focusing on relaxed breathing and smooth, controlled motion.',
          style: const TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 13,
            height: 1.55,
            color: forest,
          ),
        ),
        const SizedBox(height: 15),
        _buildMetadata(item),
      ],
    );
  }

  Widget _buildBenefitsContent(_PracticeItem item) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Benefits of this practice',
          style: TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 17,
            fontWeight: FontWeight.w700,
            color: forest,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          item.benefits,
          style: const TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 13,
            height: 1.55,
            color: forest,
          ),
        ),
      ],
    );
  }

  Widget _buildMetadata(_PracticeItem item) {
    return Row(
      children: [
        const Icon(Icons.access_time_rounded, color: forest, size: 22),
        const SizedBox(width: 8),
        Text(
          item.duration,
          style: const TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: forest,
          ),
        ),
        const SizedBox(width: 26),
        const Icon(Icons.person_outline_rounded, color: forest, size: 23),
        const SizedBox(width: 7),
        Text(
          item.level,
          style: const TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: forest,
          ),
        ),
      ],
    );
  }

  Widget _buildCompletionButton() {
    return SizedBox(
      height: 55,
      child: ElevatedButton.icon(
        onPressed: () {
          setState(() => _isCompleted = !_isCompleted);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                _isCompleted
                    ? 'Practice marked as complete.'
                    : 'Practice marked as incomplete.',
                style: const TextStyle(fontFamily: 'Montserrat'),
              ),
              duration: const Duration(seconds: 2),
            ),
          );
        },
        icon: Icon(
          _isCompleted ? Icons.check_circle : Icons.check_rounded,
          size: 23,
        ),
        label: Text(
          _isCompleted ? 'Completed' : 'Mark as Complete',
          style: const TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: green,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
        ),
      ),
    );
  }
}
