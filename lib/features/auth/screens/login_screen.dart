import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../home/screens/dashboard_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _obscurePassword = true;

  static const Color olive = Color(0xFF303E20);
  static const Color lime = Color(0xFFA3C77D);
  static const Color cream = Color(0xFFF5F2E9);

void _login() {
  final email = _emailController.text.trim();
  final password = _passwordController.text;

  if (email == 'test' && password == 'test') {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => const DashboardScreen(),
      ),
    );
  } else {
    _showMessage('Invalid username or password.');
  }
}

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: olive,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Widget _buildInput({
    required String hint,
    required IconData icon,
    required TextEditingController controller,
    bool isPassword = false,
  }) {
    return SizedBox(
      height: 52,
      child: TextField(
        controller: controller,
        obscureText: isPassword && _obscurePassword,
        keyboardType:
            isPassword ? TextInputType.visiblePassword : TextInputType.emailAddress,
        textInputAction:
            isPassword ? TextInputAction.done : TextInputAction.next,
        style: const TextStyle(
          fontFamily: 'Montserrat',
          fontSize: 13,
          color: Colors.black87,
          fontWeight: FontWeight.w400,
        ),
        decoration: InputDecoration(
          filled: true,
          fillColor: cream.withOpacity(0.97),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(28),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(28),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(28),
            borderSide: const BorderSide(color: olive, width: 1.2),
          ),
          hintText: hint,
          hintStyle: TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 13,
            color: Colors.black.withOpacity(0.62),
            fontWeight: FontWeight.w300,
          ),
          prefixIcon: Icon(icon, color: Colors.black87, size: 19),
          suffixIcon: isPassword
              ? IconButton(
                  onPressed: () {
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
                  },
                  tooltip: _obscurePassword ? 'Show password' : 'Hide password',
                  icon: Icon(
                    _obscurePassword
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    color: Colors.black87,
                    size: 19,
                  ),
                )
              : null,
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: Colors.black,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: olive,
        resizeToAvoidBottomInset: true,
        body: Stack(
          fit: StackFit.expand,
          children: [
            // Background photograph.
            Image.asset(
              'assets/images/bg1.png',
              fit: BoxFit.cover,
            ),

            // Subtle shade at the top keeps the white branding legible.
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.18),
                    Colors.transparent,
                    Colors.transparent,
                  ],
                  stops: const [0.0, 0.42, 1.0],
                ),
              ),
            ),

            // Warm ivory haze, softened to retain mountain detail.
            Positioned.fill(
              child: IgnorePointer(
                child: Opacity(
                  opacity: 0.84,
                  child: Image.asset(
                    'assets/images/login_gradient.png',
                    fit: BoxFit.fill,
                  ),
                ),
              ),
            ),

            SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final compact = constraints.maxHeight < 700;
                  final veryCompact = constraints.maxHeight < 620;

                  final topGap = veryCompact ? 2.0 : (compact ? 5.0 : 8.0);
                  final logoHeight =
                      veryCompact ? 54.0 : (compact ? 62.0 : 72.0);
                  final brandGap = compact ? 2.0 : 5.0;
                  final welcomeGap =
                      veryCompact ? 14.0 : (compact ? 17.0 : 21.0);
                  final fieldGap = compact ? 8.0 : 11.0;
                  final sectionGap = compact ? 7.0 : 10.0;
                  final horizontalPadding =
                      constraints.maxWidth < 360 ? 24.0 : 32.0;

                  return SingleChildScrollView(
                    physics: const ClampingScrollPhysics(),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: horizontalPadding,
                          vertical: compact ? 8 : 12,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(height: topGap),

                            // Shen Foundation branding.
                            Image.asset(
                              'assets/images/shen_logo.png',
                              width: compact ? 140 : 158,
                              height: logoHeight,
                              fit: BoxFit.contain,
                            ),
                            SizedBox(height: brandGap),
                            const Text(
                              'The Shen Foundation',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontFamily: 'AdobeSong',
                                color: Colors.white,
                                fontSize: 27,
                              ),
                            ),
                            const SizedBox(height: 5),
                            const Text(
                              'Q I G O N G   H E A L T H',
                              style: TextStyle(
                                fontFamily: 'Montserrat',
                                color: Colors.white,
                                fontSize: 10,
                                letterSpacing: 1.4,
                                fontWeight: FontWeight.w300,
                              ),
                            ),

                            SizedBox(height: welcomeGap + 2),

                            // Welcome heading.
                            const Text(
                              'Welcome Back',
                              style: TextStyle(
                                fontFamily: 'AdobeSong',
                                color: Colors.black,
                                fontSize: 32,
                              ),
                            ),

                            SizedBox(height: welcomeGap - 2),

                            _buildInput(
                              hint: 'Email',
                              icon: Icons.mail_outline,
                              controller: _emailController,
                            ),
                            SizedBox(height: fieldGap),
                            _buildInput(
                              hint: 'Password',
                              icon: Icons.lock_outline,
                              controller: _passwordController,
                              isPassword: true,
                            ),

                            SizedBox(height: sectionGap),

                            // Log in button.
                            SizedBox(
                              width: double.infinity,
                              height: 52,
                              child: ElevatedButton(
                                onPressed: _login,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Color(0xff5a7623),
                                  foregroundColor: Colors.white,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(28),
                                  ),
                                ),
                                child: const Text(
                                  'Log In',
                                  style: TextStyle(
                                    fontFamily: 'Montserrat',
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 0.1,
                                  ),
                                ),
                              ),
                            ),

                            // Password recovery.
                            TextButton(
                              onPressed: () => _showMessage(
                                'Password recovery will be connected next.',
                              ),
                              style: TextButton.styleFrom(
                                foregroundColor: Colors.black87,
                                padding: const EdgeInsets.symmetric(vertical: 4),
                                minimumSize: const Size(0, 32),
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              ),
                              child: const Text(
                                'Forgot password?',
                                style: TextStyle(
                                  fontFamily: 'Montserrat',
                                  color: Colors.black87,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),

                            SizedBox(height: compact ? 4 : 7),

                            // Alternative sign-in divider.
                            Row(
                              children: [
                                Expanded(
                                  child: Divider(
                                    color: Colors.black.withOpacity(0.24),
                                    thickness: 0.8,
                                  ),
                                ),
                                const Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 14),
                                  child: Text(
                                    'or',
                                    style: TextStyle(
                                      fontFamily: 'Montserrat',
                                      color: Colors.black54,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w300,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Divider(
                                    color: Colors.black.withOpacity(0.24),
                                    thickness: 0.8,
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: compact ? 9 : 12),

                            // Google sign-in.
                            SizedBox(
                              width: double.infinity,
                              height: 50,
                              child: OutlinedButton(
                                onPressed: () => _showMessage(
                                  'Google sign-in will be connected next.',
                                ),
                                style: OutlinedButton.styleFrom(
                                  backgroundColor: cream.withOpacity(0.96),
                                  foregroundColor: Colors.black,
                                  side: BorderSide(
                                    color: Colors.black.withOpacity(0.16),
                                    width: 0.8,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(28),
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      'assets/images/google_logo.png',
                                      width: 22,
                                      height: 22,
                                      fit: BoxFit.contain,
                                    ),
                                    const SizedBox(width: 12),
                                    const Text(
                                      'Continue with Google',
                                      style: TextStyle(
                                        fontFamily: 'Montserrat',
                                        fontSize: 13,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            SizedBox(height: compact ? 10 : 15),

                            // Sign-up navigation.
                            Wrap(
                              alignment: WrapAlignment.center,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                const Text(
                                  'Don’t have an account? ',
                                  style: TextStyle(
                                    fontFamily: 'Montserrat',
                                    color: Colors.black87,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () => _showMessage(
                                    'Account creation will be added next.',
                                  ),
                                  child: const Text(
                                    'Sign Up',
                                    style: TextStyle(
                                      fontFamily: 'Montserrat',
                                      color: olive,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: compact ? 3 : 7),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
