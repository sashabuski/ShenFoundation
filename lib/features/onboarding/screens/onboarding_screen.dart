
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../auth/screens/login_screen.dart';
class OnboardingScreen extends StatefulWidget {
  final VoidCallback? onFinished;

  const OnboardingScreen({
    super.key,
    this.onFinished,
  });

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with TickerProviderStateMixin {

  int _currentPage = 0;
  bool _isTransitioning = false;
  double _dragOffset = 0;

  late AnimationController _dragController;
  late AnimationController _textFadeController;
  late Animation<double> _dragAnimation;

  static const Color lime = Color(0xFFA3C77D);
  static const Color olive = Color(0xFF303E20);

  static const double swipeThreshold = 0.25;
  static const double swipeVelocityThreshold = 700;

  // Controls how quickly text fades while being dragged.
  static const double textFadeDistance = 0.8;

  final List<Map<String, String>> _pages = [
    {
      'image': 'assets/images/onboarding_1.png',
      'title': 'Ancient Wisdom\nfor Modern Health',
      'description':
          'Qigong practices to support movement, breath, and vitality in daily life.',
    },
    {
      'image': 'assets/images/onboarding_2.png',
      'title': 'Guided Practices',
      'description':
          'Follow easy-to-learn Qigong sessions for all levels, from beginner to advanced.',
    },
    {
      'image': 'assets/images/onboarding_3.png',
      'title': 'A Balanced You',
      'description':
          'Reduce stress, improve energy, and cultivate long-term wellbeing.',
    },
  ];

  @override
  void initState() {
    super.initState();

    _dragController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    );

    _dragAnimation = Tween<double>(
      begin: 0,
      end: 0,
    ).animate(_dragController);

    _dragController.addListener(() {
      if (mounted) {
        setState(() {
          _dragOffset = _dragAnimation.value;
        });
      }
    });

    _textFadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
      value: 1,
    );
  }

  // Animate the text to a specific horizontal position.
  Future<void> _animateDragTo(
    double target, {
    int duration = 250,
  }) async {
    _dragController.stop();

    _dragAnimation = Tween<double>(
      begin: _dragOffset,
      end: target,
    ).animate(
      CurvedAnimation(
        parent: _dragController,
        curve: Curves.easeOutCubic,
      ),
    );

    _dragController.duration = Duration(milliseconds: duration);
    _dragController.reset();

    await _dragController.forward();
  }

  // Shared navigation function for both swipes and buttons.
  Future<void> _navigateToPage(
    int newPage, {
    required int direction,
  }) async {
    if (_isTransitioning ||
        newPage < 0 ||
        newPage >= _pages.length ||
        newPage == _currentPage) {
      return;
    }

    setState(() {
      _isTransitioning = true;
    });

    try {
      final screenWidth = MediaQuery.of(context).size.width;

      // Slide the current text off-screen.
      await _animateDragTo(
        screenWidth * direction.toDouble(),
        duration: 450,
      );

      if (!mounted) return;

      // Change page and reset text position.
      setState(() {
        _currentPage = newPage;
        _dragOffset = 0;
      });

      // Fade in the new text.
      _textFadeController.reset();
      await _textFadeController.forward();
    } finally {
      if (mounted) {
        setState(() {
          _isTransitioning = false;
          _dragOffset = 0;
        });
      }
    }
  }

  // Called continuously while the user drags.
  void _handleDragUpdate(DragUpdateDetails details) {
    if (_isTransitioning) return;

    final screenWidth = MediaQuery.of(context).size.width;
    final lastPage = _pages.length - 1;

    setState(() {
      var nextOffset = _dragOffset + details.delta.dx;

      // First page: prevent dragging the text to the right.
      if (_currentPage == 0) {
        nextOffset = nextOffset.clamp(-screenWidth, 0).toDouble();
      }
      // Final page: prevent dragging the text to the left.
      else if (_currentPage == lastPage) {
        nextOffset = nextOffset.clamp(0, screenWidth).toDouble();
      }
      // Middle pages can be dragged in either direction.
      else {
        nextOffset = nextOffset.clamp(-screenWidth, screenWidth).toDouble();
      }

      _dragOffset = nextOffset;
    });
  }

  // Decide whether to complete the swipe or return to centre.
  Future<void> _handleDragEnd(DragEndDetails details) async {
    if (_isTransitioning) return;

    final screenWidth = MediaQuery.of(context).size.width;
    final velocity = details.primaryVelocity ?? 0;
    final distanceThreshold = screenWidth * swipeThreshold;

    int direction = 0;

    if (_dragOffset.abs() >= distanceThreshold) {
      direction = _dragOffset < 0 ? -1 : 1;
    } else if (velocity.abs() >= swipeVelocityThreshold) {
      direction = velocity < 0 ? -1 : 1;
    }

    if (direction == 0) {
      await _returnTextToCentre();
      return;
    }

    final newPage = direction < 0
        ? _currentPage + 1
        : _currentPage - 1;

    if (newPage < 0 || newPage >= _pages.length) {
      await _returnTextToCentre();
      return;
    }

    await _navigateToPage(
      newPage,
      direction: direction,
    );
  }

  // Return text to the centre after an incomplete swipe.
  Future<void> _returnTextToCentre() async {
    if (_isTransitioning) return;

    setState(() {
      _isTransitioning = true;
    });

    try {
      await _animateDragTo(0, duration: 220);
    } finally {
      if (mounted) {
        setState(() {
          _isTransitioning = false;
          _dragOffset = 0;
        });
      }
    }
  }

  // Next button.
  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _navigateToPage(
        _currentPage + 1,
        direction: -1,
      );
    } else {
      _finishOnboarding();
    }
  }

  // Skip button.
  void _skipOnboarding() {
    if (_currentPage < _pages.length - 1) {
      _navigateToPage(
        _pages.length - 1,
        direction: -1,
      );
    }
  }

  void _finishOnboarding() {
  if (widget.onFinished != null) {
    widget.onFinished!();
    return;
  }

  Navigator.of(context).pushReplacement(
    PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 900),
      pageBuilder: (context, animation, secondaryAnimation) {
        return const LoginScreen();
      },
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: CurvedAnimation(
            parent: animation,
            curve: Curves.easeInOut,
          ),
          child: child,
        );
      },
    ),
  );
}

  @override
  void dispose() {
    _dragController.dispose();
    _textFadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final page = _pages[_currentPage];
    final isLastPage = _currentPage == _pages.length - 1;

    final screenWidth = MediaQuery.of(context).size.width;

    // Calculate opacity from the text's horizontal position.
    final dragOpacity = (
      1.0 - (_dragOffset.abs() / (screenWidth * textFadeDistance))
    ).clamp(0.0, 1.0);


    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: Colors.black,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: olive,
        body: Stack(
          fit: StackFit.expand,
          children: [

            // Background image crossfade.
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 800),
              switchInCurve: Curves.easeInOut,
              switchOutCurve: Curves.easeInOut,
              transitionBuilder: (child, animation) {
                return FadeTransition(
                  opacity: animation,
                  child: child,
                );
              },
              child: SizedBox.expand(
                key: ValueKey(page['image']),
                child: Image.asset(
                  page['image']!,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // Dark gradient overlay.
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0x33000000),
                    Color(0x00000000),
                    Color(0x66000000),
                    Color(0xCC1B2717),
                  ],
                  stops: [0.0, 0.30, 0.60, 1.0],
                ),
              ),
            ),

            SafeArea(
              child: Column(
                children: [

                  // Skip button.
                  Align(
                    alignment: Alignment.topRight,
                    child: Padding(
                      padding: const EdgeInsets.only(
                        top: 12,
                        right: 24,
                      ),
                      child: TextButton(
                        onPressed: _isTransitioning
                            ? null
                            : _skipOnboarding,
                        child: const Text(
                          'Skip',
                          style: TextStyle(
                            fontFamily: 'Montserrat',
                            fontSize: 14,
                            color: Colors.white,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const Spacer(flex: 5),

                  // Text follows the user's finger and fades with movement.
                  ClipRect(
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onHorizontalDragUpdate: _handleDragUpdate,
                      onHorizontalDragEnd: _handleDragEnd,
                      child: SizedBox(
                        width: double.infinity,
                        child: Transform.translate(
                          offset: Offset(_dragOffset, 0),
                          child: FadeTransition(
                            opacity: _textFadeController,
                            child: Opacity(
                              opacity: dragOpacity,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 32,
                                ),
                                child: Column(
                                  children: [
                                    // Heading.
                                    Text(
                                      page['title']!,
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        fontFamily: 'AdobeSong',
                                        color: Colors.white,
                                        fontSize: 32,
                                        height: 1.2,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    const SizedBox(height: 20),
                                    // Description.
                                    Text(
                                      page['description']!,
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        fontFamily: 'Montserrat',
                                        color: Colors.white,
                                        fontSize: 14,
                                        height: 1.7,
                                        fontWeight: FontWeight.w200,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  const Spacer(flex: 2),

                  // Page indicators.
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      _pages.length,
                      (index) {
                        final selected = _currentPage == index;

                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 350),
                          curve: Curves.easeInOut,
                          margin: const EdgeInsets.symmetric(
                            horizontal: 5,
                          ),
                          width: selected ? 12 : 9,
                          height: selected ? 12 : 9,
                          decoration: BoxDecoration(
                            color: selected
                                ? lime
                                : Colors.white.withOpacity(0.45),
                            shape: BoxShape.circle,
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Stationary button with crossfading label.
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: SizedBox(
                      width: double.infinity,
                      height: 58,
                      child: ElevatedButton(
                        onPressed: _isTransitioning ? null : _nextPage,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: lime,
                          foregroundColor: olive,
                          disabledBackgroundColor: lime,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(40),
                          ),
                        ),
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 350),
                          transitionBuilder: (child, animation) {
                            return FadeTransition(
                              opacity: animation,
                              child: child,
                            );
                          },
                          child: Row(
                            key: ValueKey(isLastPage),
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                isLastPage ? 'Get Started' : 'Next',
                                style: const TextStyle(
                                  fontFamily: 'Montserrat',
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black,
                                ),
                              ),
                              if (!isLastPage) ...[
                                const SizedBox(width: 12),
                                const Icon(
                                  Icons.arrow_forward,
                                  size: 19,
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
