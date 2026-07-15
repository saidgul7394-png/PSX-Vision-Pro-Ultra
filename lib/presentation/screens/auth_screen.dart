import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dashboard_screen.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _phoneController = TextEditingController();
  final _otpController = TextEditingController();
  
  bool _isPhoneMode = false;
  bool _otpSent = false;
  bool _isLoading = false;

  void _handleEmailLogin() async {
    setState(() => _isLoading = true);
    // Real Firebase Authentication execution mock:
    // await FirebaseAuth.instance.signInWithEmailAndPassword(
    //   email: _emailController.text, password: _passwordController.text
    // );
    await Future.delayed(const Duration(milliseconds: 1000));
    setState(() => _isLoading = false);
    _navigateToDashboard();
  }

  void _handleGoogleLogin() async {
    setState(() => _isLoading = true);
    // Google Sign-In with Firebase Authentication Integration:
    // final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
    // final GoogleSignInAuthentication? googleAuth = await googleUser?.authentication;
    // final credential = GoogleAuthProvider.credential(
    //   accessToken: googleAuth?.accessToken, idToken: googleAuth?.idToken
    // );
    // await FirebaseAuth.instance.signInWithCredential(credential);
    await Future.delayed(const Duration(milliseconds: 1200));
    setState(() => _isLoading = false);
    _navigateToDashboard();
  }

  void _handlePhoneOTP() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(milliseconds: 800));
    setState(() {
      _isLoading = false;
      _otpSent = true;
    });
  }

  void _verifyOTP() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(milliseconds: 1000));
    setState(() => _isLoading = false);
    _navigateToDashboard();
  }

  void _navigateToDashboard() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const DashboardScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: size.height),
          child: IntrinsicHeight(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
              const SizedBox(height: 40),
              // Brand Heading
              Icon(Icons.query_stats, color: theme.colorScheme.secondary, size: 64),
              const SizedBox(height: 16),
              Text(
                'PSX VISION PRO ULTRA',
                textAlign: TextAlign.center,
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.primary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Access the most powerful Pakistani investment network.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 48),

              // Glassmorphism Card Wrapper
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: theme.cardTheme.color?.withOpacity(0.85) ?? const Color(0xFF0B132B),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: const Color(0xFF1E293B)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      _isPhoneMode ? 'Phone Authentication' : 'Email Terminal Authentication',
                      style: GoogleFonts.spaceGrotesk(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: 20),

                    if (!_isPhoneMode) ...[
                      // Email Sign In Inputs
                      TextField(
                        controller: _emailController,
                        decoration: _buildInputDecoration('Email Address', Icons.email_outlined),
                        keyboardType: TextInputType.emailAddress,
                      ),
                      const SizedBox(height: 16),
                      TextField(
                        controller: _passwordController,
                        decoration: _buildInputDecoration('Access PIN / Password', Icons.lock_outline),
                        obscureText: true,
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: _isLoading ? null : _handleEmailLogin,
                        style: _buildButtonStyle(theme.colorScheme.secondary),
                        child: _isLoading 
                            ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.black))
                            : const Text('Connect Terminal', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
                      ),
                    ] else ...[
                      // Phone OTP Inputs
                      if (!_otpSent) ...[
                        TextField(
                          controller: _phoneController,
                          decoration: _buildInputDecoration('Mobile Number (+92)', Icons.phone_android),
                          keyboardType: TextInputType.phone,
                        ),
                        const SizedBox(height: 24),
                        ElevatedButton(
                          onPressed: _isLoading ? null : _handlePhoneOTP,
                          style: _buildButtonStyle(theme.colorScheme.secondary),
                          child: const Text('Send Verification PIN', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
                        ),
                      ] else ...[
                        TextField(
                          controller: _otpController,
                          decoration: _buildInputDecoration('Enter 6-Digit PIN', Icons.password),
                          keyboardType: TextInputType.number,
                        ),
                        const SizedBox(height: 24),
                        ElevatedButton(
                          onPressed: _isLoading ? null : _verifyOTP,
                          style: _buildButtonStyle(theme.colorScheme.secondary),
                          child: const Text('Confirm PIN & Connect', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
                        ),
                      ],
                    ],
                    
                    const SizedBox(height: 16),
                    TextButton(
                      onPressed: () => setState(() {
                        _isPhoneMode = !_isPhoneMode;
                        _otpSent = false;
                      }),
                      child: Text(
                        _isPhoneMode ? 'Use Email / Password instead' : 'Use Phone PIN verification',
                        style: TextStyle(color: theme.colorScheme.secondary),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),
              // Social & Guest Logins
              const Row(
                children: [
                  Expanded(child: Divider(color: Color(0xFF1E293B))),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text('ALTERNATIVE ACCESS', style: TextStyle(fontSize: 10, letterSpacing: 1.5, color: Colors.grey)),
                  ),
                  Expanded(child: Divider(color: Color(0xFF1E293B))),
                ],
              ),
              const SizedBox(height: 24),

              OutlinedButton.icon(
                onPressed: _isLoading ? null : _handleGoogleLogin,
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  side: const BorderSide(color: Color(0xFF1E293B)),
                ),
                icon: const Icon(Icons.g_mobiledata, size: 30, color: Colors.redAccent),
                label: Text('Secure Auth with Google Cloud', style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.bold)),
              ),
              
              const SizedBox(height: 12),
              
              TextButton(
                onPressed: _navigateToDashboard,
                child: const Text(
                  'Access Terminal as Guest (Read-Only)',
                  style: TextStyle(color: Colors.grey, decoration: TextDecoration.underline),
                ),
              ),
              const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _buildInputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, size: 20, color: Colors.grey),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: Color(0xFF1E293B))),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: Color(0xFF1E293B))),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: Color(0xFF10B981))),
      labelStyle: const TextStyle(fontSize: 14, color: Colors.grey),
    );
  }

  ButtonStyle _buildButtonStyle(Color color) {
    return ElevatedButton.styleFrom(
      backgroundColor: color,
      padding: const EdgeInsets.symmetric(vertical: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    );
  }
}
