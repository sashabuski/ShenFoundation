
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter/foundation.dart';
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
  bool _isLoading = false;
  bool _isFadingOut = false;
  static const Color olive = Color(0xFF303E20);
  static const Color sage = Color(0xFFA3C87E);
  static const Color cream = Color(0xFFF5F2E9);
  static const Color warmWhite = Color(0xFFFEFCF8);
  static const Color outline = Color(0xFFE2E4D7);
  static const Color muted = Color(0xFF546342);

  // Fade out the login screen, then navigate to the dashboard.
  Future<void> _navigateToDashboard() async {
    if (!mounted) return;

    setState(() => _isFadingOut = true);

    await Future.delayed(const Duration(milliseconds: 400));

    if (!mounted) return;

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => const DashboardScreen(),
      ),
    );
  }

  // Create or update the user's Firestore profile.
  Future<void> _createUserProfile(User user) async {
    final userRef = FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid);

    final existingUser = await userRef.get();

    final profileData = <String, dynamic>{
      'uid': user.uid,
      'email': user.email,
      'displayName': user.displayName ?? '',
      'photoURL': user.photoURL,
      'lastLoginAt': FieldValue.serverTimestamp(),
    };

    if (!existingUser.exists) {
      profileData['createdAt'] = FieldValue.serverTimestamp();
    }

    await userRef.set(
      profileData,
      SetOptions(merge: true),
    );
  }

  // Email and password login.

Future<void> _login() async {
  if (_isLoading) return;

  // TEMPORARY TESTING BYPASS
  if (kDebugMode) {
    await _navigateToDashboard();
    return;
  }

  // Normal Firebase login
  final email = _emailController.text.trim();
  final password = _passwordController.text;

  if (email.isEmpty || password.isEmpty) {
    _showMessage('Please enter your email and password.');
    return;
  }

  setState(() => _isLoading = true);

  try {
    final credential = await FirebaseAuth.instance
        .signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = credential.user;

    if (user != null) {
      await _createUserProfile(user);
      await _navigateToDashboard();
    }
  } on FirebaseAuthException catch (e) {
    String message;

    switch (e.code) {
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        message = 'Incorrect email or password.';
        break;
      case 'invalid-email':
        message = 'Please enter a valid email address.';
        break;
      case 'user-disabled':
        message = 'This account has been disabled.';
        break;
      case 'too-many-requests':
        message = 'Too many attempts. Please try again later.';
        break;
      default:
        message = e.message ?? 'Unable to sign in.';
    }

    _showMessage(message);
  } catch (e) {
    _showMessage('Something went wrong. Please try again.');
  } finally {
    if (mounted) {
      setState(() => _isLoading = false);
    }
  }
}


  // Google Sign-In.
  Future<void> _googleLogin() async {
    if (_isLoading) return;

    setState(() => _isLoading = true);

    try {
      // Initialise Google Sign-In.
      await GoogleSignIn.instance.initialize();

      // Open Google's account picker.
      final GoogleSignInAccount googleUser =
          await GoogleSignIn.instance.authenticate();

      // Retrieve authentication token.
      final GoogleSignInAuthentication googleAuth =
          googleUser.authentication;

      final idToken = googleAuth.idToken;

      if (idToken == null) {
        throw Exception('Google did not return an ID token.');
      }

      // Create Firebase credential.
      final credential = GoogleAuthProvider.credential(
        idToken: idToken,
      );

      // Sign in to Firebase.
      final userCredential = await FirebaseAuth.instance
          .signInWithCredential(credential);

      final user = userCredential.user;

      if (user != null) {
        await _createUserProfile(user);
        await _navigateToDashboard();
      }
    } catch (e) {
      final error = e.toString().toLowerCase();

      if (error.contains('cancel')) {
        // User closed the Google account picker.
      } else {
        _showMessage(
          'Google Sign-In failed. Please try again.',
        );
        debugPrint('Google Sign-In error: $e');
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  void _showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: olive,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Widget _fieldLabel(String label) {
    return Text(
      label,
      style: const TextStyle(
        fontFamily: 'Montserrat',
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: Color(0xFF1C1C17),
      ),
    );
  }

  Widget _buildInput({
    required TextEditingController controller,
    required String hint,
    bool isPassword = false,
  }) {
    return SizedBox(
      height: 54,
      child: TextField(
        controller: controller,
        obscureText: isPassword && _obscurePassword,
        keyboardType: isPassword
            ? TextInputType.visiblePassword
            : TextInputType.emailAddress,
        textInputAction:
            isPassword ? TextInputAction.done : TextInputAction.next,
        onSubmitted: isPassword ? (_) => _login() : null,
        style: const TextStyle(
          fontFamily: 'Montserrat',
          fontSize: 14,
          color: Color(0xFF1C1C17),
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 13,
            color: Color(0xFF75786E),
          ),
          filled: true,
          fillColor: warmWhite,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(17),
            borderSide: const BorderSide(color: outline),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(17),
            borderSide: const BorderSide(color: outline),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(17),
            borderSide: const BorderSide(color: olive, width: 1.2),
          ),
          suffixIcon: isPassword
              ? IconButton(
                  tooltip: _obscurePassword
                      ? 'Show password'
                      : 'Hide password',
                  onPressed: () {
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
                  },
                  icon: Icon(
                    _obscurePassword
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    color: const Color(0xFF45483F),
                    size: 21,
                  ),
                )
              : null,
        ),
      ),
    );
  }

  Widget _socialButton({
    required String label,
    required VoidCallback onPressed,
    Widget? leading,
  }) {
    return SizedBox(
      height: 54,
      child: OutlinedButton(
        onPressed: _isLoading ? null : onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: warmWhite,
          foregroundColor: const Color(0xFF1C1C17),
          side: const BorderSide(color: outline),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (leading != null) ...[
              leading,
              const SizedBox(width: 8),
            ],
            Flexible(
              child: Text(
                label,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontFamily: 'Montserrat',
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: cream,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: cream,
        resizeToAvoidBottomInset: true,
        body: AnimatedOpacity(
          opacity: _isFadingOut ? 0.0 : 1.0,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeOut,
          child: SafeArea(
            child: LayoutBuilder(
            builder: (context, constraints) {
              final horizontalPadding =
                  constraints.maxWidth < 360 ? 20.0 : 28.0;

              return SingleChildScrollView(
                physics: const ClampingScrollPhysics(),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight,
                  ),
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                      horizontalPadding,
                      24,
                      horizontalPadding,
                      24,
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(
                          maxWidth: 520,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Brand logo
                            SizedBox(
                              width: 68,
                              height: 68,
                              child: Image.asset(
                                'assets/images/dash_logo.png',
                                fit: BoxFit.contain,
                              ),
                            ),

                            const SizedBox(height: 17),

                            const Text(
                              'THE SHEN FOUNDATION · 4TIMES4HEALTH',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontFamily: 'Montserrat',
                                fontSize: 10,
                                letterSpacing: 0.65,
                                fontWeight: FontWeight.w600,
                                color: muted,
                              ),
                            ),

                            const SizedBox(height: 12),

                            const Text(
                              'Welcome back',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontFamily: 'AdobeSong',
                                fontSize: 35,
                                height: 1.1,
                                color: Color(0xFF1C1C17),
                              ),
                            ),

                            const SizedBox(height: 10),

                            const Text(
                              'Return to your four daily moments of Qigong practice.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontFamily: 'Montserrat',
                                fontSize: 13,
                                height: 1.5,
                                color: Color(0xFF45483F),
                              ),
                            ),

                            const SizedBox(height: 28),

                            // Login form card
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(25),
                                border: Border.all(color: outline),
                                boxShadow: [
                                  BoxShadow(
                                    color: olive.withOpacity(0.07),
                                    blurRadius: 25,
                                    offset: const Offset(0, 9),
                                  ),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _fieldLabel('Email address'),

                                  const SizedBox(height: 8),

                                  _buildInput(
                                    controller: _emailController,
                                    hint: 'you@example.com',
                                  ),

                                  const SizedBox(height: 20),

                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      _fieldLabel('Password'),
                                      GestureDetector(
                                        onTap: () => _showMessage(
                                          'Password recovery will be connected next.',
                                        ),
                                        child: const Text(
                                          'Forgot password?',
                                          style: TextStyle(
                                            fontFamily: 'Montserrat',
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500,
                                            color: muted,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 8),

                                  _buildInput(
                                    controller: _passwordController,
                                    hint: 'Enter your password',
                                    isPassword: true,
                                  ),

                                  const SizedBox(height: 20),

                                  // Sign in
                                  SizedBox(
                                    width: double.infinity,
                                    height: 54,
                                    child: ElevatedButton(
                                      onPressed:
                                          _isLoading ? null : _login,
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: olive,
                                        foregroundColor: cream,
                                        disabledBackgroundColor:
                                            olive.withOpacity(0.6),
                                        elevation: 0,
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(28),
                                        ),
                                      ),
                                      child: _isLoading
                                          ? const SizedBox(
                                              width: 21,
                                              height: 21,
                                              child:
                                                  CircularProgressIndicator(
                                                strokeWidth: 2,
                                                color: cream,
                                              ),
                                            )
                                          : const Text(
                                              'Sign In',
                                              style: TextStyle(
                                                fontFamily: 'Montserrat',
                                                fontSize: 14,
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                    ),
                                  ),

                                  const SizedBox(height: 19),

                                  // Divider
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Divider(
                                          color: outline,
                                          thickness: 1,
                                        ),
                                      ),
                                      const Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 14,
                                        ),
                                        child: Text(
                                          'or',
                                          style: TextStyle(
                                            fontFamily: 'Montserrat',
                                            fontSize: 12,
                                            color: Color(0xFF75786E),
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        child: Divider(
                                          color: outline,
                                          thickness: 1,
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 18),

                                  // Social login buttons
                                  Row(
                                    children: [
                                      Expanded(
                                        child: _socialButton(
                                          label: 'Apple',
                                          onPressed: () => _showMessage(
                                            'Apple Sign-In will be added later.',
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: _socialButton(
                                          label: 'Google',
                                          onPressed: _googleLogin,
                                          leading: Image.asset(
                                            'assets/images/google_logo.png',
                                            width: 18,
                                            height: 18,
                                            fit: BoxFit.contain,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 24),

                            // Create account footer
                            Wrap(
                              alignment: WrapAlignment.center,
                              crossAxisAlignment:
                                  WrapCrossAlignment.center,
                              children: [
                                const Text(
                                  'New to 4Times4Health? ',
                                  style: TextStyle(
                                    fontFamily: 'Montserrat',
                                    fontSize: 12,
                                    color: Color(0xFF45483F),
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () => _showMessage(
                                    'Account creation will be added next.',
                                  ),
                                  child: const Text(
                                    'Create an account',
                                    style: TextStyle(
                                      fontFamily: 'Montserrat',
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: olive,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
            ),
          ),
        ),
      ),
    );
  }
}
