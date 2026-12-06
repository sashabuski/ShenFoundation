
import 'package:flutter/material.dart';
import 'dart:async';
import '../../onboarding/screens/onboarding_screen.dart';
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  Timer? _navigationTimer;
  static const Color olive = Color(0xFF303E20);
  static const Color lime = Color(0xFFB9D85B);
  static const Color ivory = Color(0xFFF5F2E9);

  // Splash screen spacing
  static const double logoTitleGap = 5;
  static const double titleSubtitleGap = 0;
  static const double subtitleTaglineGap = 16;
  static const double taglineLoaderGap = 48;

 @override
void initState() {
  super.initState();

  _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1500),
  );

  _fadeAnimation = CurvedAnimation(
    parent: _controller,
    curve: Curves.easeInOut,
  );

  _controller.forward();

  // Navigate to onboarding after splash screen
_navigationTimer = Timer(
  const Duration(seconds: 3),
  () async {
    if (!mounted) return;

    // Preload the first onboarding background image.
    await precacheImage(
      const AssetImage('assets/images/onboarding_1.png'),
      context,
    );

    if (!mounted) return;

    Navigator.of(context).pushReplacement(
  PageRouteBuilder(
    transitionDuration: const Duration(milliseconds: 900),
    pageBuilder: (context, animation, secondaryAnimation) =>
        const OnboardingScreen(),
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
  },
);
}

  @override
void dispose() {
  _navigationTimer?.cancel();
  _controller.dispose();
  super.dispose();
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [

          // Background image
          Image.asset(
            'assets/images/bg1.png',
            fit: BoxFit.cover,
          ),

          // Dark overlay
          Container(
            color: Colors.black.withOpacity(0.15),
          ),

          // Splash screen content
          SafeArea(
            child: Center(
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    // Shen Foundation logo
                    Image.asset(
                      'assets/images/shen_logo.png',
                      width: 200,
                      fit: BoxFit.contain,
                    ),

                    const SizedBox(height: logoTitleGap),

                    // Foundation name
                    const Text(
                      'The Shen Foundation',
                      style: TextStyle(
                        fontFamily: 'AdobeSong',
                        color: Colors.white,
                        fontSize: 32,
                        letterSpacing: 1.2,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const SizedBox(height: titleSubtitleGap),

                    // App descriptor
                    const Text(
                      'QIGONG HEALTH',
                      style: TextStyle(
                        fontFamily: 'Montserrat',
                        color: Colors.white,
                        fontSize: 15,
                        letterSpacing: 2.5,
                        fontWeight: FontWeight.w100,
                      ),
                    ),

                    const SizedBox(height: subtitleTaglineGap),

                    // Tagline
                    RichText(
                      text: TextSpan(
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          letterSpacing: 1.2,
                          fontWeight: FontWeight.w300,
                        ),
                        children: [

                          const TextSpan(text: 'Move'),

                          WidgetSpan(
                            alignment: PlaceholderAlignment.middle,
                            child: Transform.translate(
                              offset: const Offset(0, -0.5),
                              child: Container(
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                ),
                                width: 4,
                                height: 4,
                                decoration: const BoxDecoration(
                                  color: Color(0xFFA3C87E),
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                          ),

                          const TextSpan(text: 'Breathe'),

                          WidgetSpan(
                            alignment: PlaceholderAlignment.middle,
                            child: Transform.translate(
                              offset: const Offset(0, -0.5),
                              child: Container(
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                ),
                                width: 4,
                                height: 4,
                                decoration: const BoxDecoration(
                                  color: Color(0xFFA3C87E),
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                          ),

                          const TextSpan(text: 'Balance'),

                          WidgetSpan(
                            alignment: PlaceholderAlignment.middle,
                            child: Transform.translate(
                              offset: const Offset(0, -0.5),
                              child: Container(
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                ),
                                width: 4,
                                height: 4,
                                decoration: const BoxDecoration(
                                  color: Color(0xFFA3C87E),
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                          ),

                          const TextSpan(text: 'Rejuvenate'),
                        ],
                      ),
                    ),

                    const SizedBox(height: taglineLoaderGap),

                    // Loading indicator
                    const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          Color(0xFFA3C87E),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
