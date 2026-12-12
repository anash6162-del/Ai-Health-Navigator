import '../../user/home/screens/home_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../../../core/theme/app_colors.dart';
import '../services/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'sign_up_screen.dart';
class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _formKey = GlobalKey<FormState>();

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _phoneController = TextEditingController();
  final _otpController = TextEditingController();

  bool _obscurePassword = true;
  bool _useOtp = false;

  String _selectedCountryCode = '+977';

  static const List<Map<String, String>> _countries = [
    {'name': 'Nepal', 'code': '+977'},
    {'name': 'India', 'code': '+91'},
    {'name': 'United States', 'code': '+1'},
    {'name': 'United Kingdom', 'code': '+44'},
    {'name': 'Australia', 'code': '+61'},
    {'name': 'Canada', 'code': '+1'},
    {'name': 'UAE', 'code': '+971'},
    {'name': 'Japan', 'code': '+81'},
  ];

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _phoneController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }


  final AuthService _authService = AuthService();

  bool _isLoading = false;
  String? _verificationId;

  Future<void> _signIn() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_useOtp) {
      _showMessage(
        'Phone OTP authentication will be implemented next.',
      );
      return;
    }

    final email = _emailController.text.trim();
    final password = _passwordController.text;

    // Email/password provider cannot authenticate mobile numbers.
    if (!email.contains('@')) {
      _showMessage(
        'Please sign in using your email address. '
            'Use the OTP tab for mobile login.',
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      await _authService.signInWithEmail(
        email: email,
        password: password,
      );

      if (!mounted) return;

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (context) => const HomeScreen(),
        ),
            (route) => false,
      );
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;

      switch (e.code) {
        case 'user-not-found':
        case 'invalid-credential':
        case 'wrong-password':
          _showMessage('Incorrect email or password.');
          break;
        case 'invalid-email':
          _showMessage('Please enter a valid email address.');
          break;
        case 'user-disabled':
          _showMessage('This account has been disabled.');
          break;
        case 'too-many-requests':
          _showMessage('Too many attempts. Please try again later.');
          break;
        default:
          _showMessage('Sign-in failed: ${e.message ?? e.code}');
      }
    } catch (e) {
      if (!mounted) return;
      _showMessage('Something went wrong. Please try again.');
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _sendOtp() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final phoneNumber =
        '$_selectedCountryCode${_phoneController.text.trim()}';

    setState(() => _isLoading = true);

    try {
      await _authService.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        verificationCompleted: (PhoneAuthCredential credential) async {
          await FirebaseAuth.instance.signInWithCredential(credential);

          if (!mounted) return;

          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (context) => const HomeScreen(),
            ),
                (route) => false,
          );
        },
        verificationFailed: (FirebaseAuthException e) {
          if (!mounted) return;

          _showMessage(
            'OTP verification failed: ${e.message ?? e.code}',
          );

          setState(() => _isLoading = false);
        },
        codeSent: (String verificationId, int? resendToken) {
          if (!mounted) return;

          setState(() {
            _verificationId = verificationId;
            _isLoading = false;
          });

          _showMessage('OTP sent successfully!');
        },
        codeAutoRetrievalTimeout: (String verificationId) {
          _verificationId = verificationId;
        },
      );
    } catch (e) {
      if (!mounted) return;

      _showMessage('Unable to send OTP. Please try again.');

      setState(() => _isLoading = false);
    }
  }
  Future<void> _verifyOtp() async {
    final smsCode = _otpController.text.trim();

    if (_verificationId == null) {
      _showMessage('Please request an OTP first.');
      return;
    }

    if (!RegExp(r'^[0-9]{6}$').hasMatch(smsCode)) {
      _showMessage('Please enter a valid 6-digit OTP.');
      return;
    }

    setState(() => _isLoading = true);

    try {
      await _authService.signInWithPhoneCredential(
        verificationId: _verificationId!,
        smsCode: smsCode,
      );

      if (!mounted) return;

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (context) => const HomeScreen(),
        ),
            (route) => false,
      );
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;

      switch (e.code) {
        case 'invalid-verification-code':
          _showMessage('Incorrect OTP. Please try again.');
          break;
        case 'session-expired':
          _showMessage('OTP expired. Please request a new one.');
          break;
        default:
          _showMessage('Verification failed: ${e.message ?? e.code}');
      }
    } catch (e) {
      if (!mounted) return;
      _showMessage('Something went wrong. Please try again.');
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }
  Future<void> _resetPassword() async {
    final email = _emailController.text.trim();

    if (email.isEmpty) {
      _showMessage('Please enter your email address first.');
      return;
    }

    final isValidEmail = RegExp(
      r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
    ).hasMatch(email);

    if (!isValidEmail) {
      _showMessage('Please enter a valid email address.');
      return;
    }

    setState(() => _isLoading = true);

    try {
      await _authService.sendPasswordResetEmail(email: email);

      if (!mounted) return;
      _showMessage('Password reset email sent. Please check your inbox.');
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;

      switch (e.code) {
        case 'invalid-email':
          _showMessage('Please enter a valid email address.');
          break;
        case 'user-not-found':
          _showMessage('No account found with this email address.');
          break;
        case 'too-many-requests':
          _showMessage('Too many attempts. Please try again later.');
          break;
        default:
          _showMessage('Password reset failed: ${e.message ?? e.code}');
      }
    } catch (e) {
      if (!mounted) return;
      _showMessage('Something went wrong. Please try again.');
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  String? _validateLoginIdentifier(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your email or mobile number';
    }

    final input = value.trim();

    final isEmail = RegExp(
      r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
    ).hasMatch(input);

    final isPhone = RegExp(
      r'^\+?[0-9]{7,15}$',
    ).hasMatch(input);

    if (!isEmail && !isPhone) {
      return 'Enter a valid email or mobile number';
    }

    return null;
  }

  String? _validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your mobile number';
    }

    if (_selectedCountryCode == '+977') {
      if (!RegExp(r'^(96|97|98)[0-9]{8}$').hasMatch(value)) {
        return 'Enter a valid 10-digit Nepal mobile number';
      }
    } else {
      if (!RegExp(r'^[0-9]{7,15}$').hasMatch(value)) {
        return 'Enter a valid mobile number';
      }
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 26,
            vertical: 24,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back_rounded),
                ),

                const SizedBox(height: 28),

                const Text(
                  'Welcome Back!',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: AppColors.darkNavy,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  'Sign in to continue your healthcare journey.',
                  style: TextStyle(
                    fontSize: 15,
                    color: AppColors.textSecondary,
                  ),
                ),

                const SizedBox(height: 32),

                // Login method selector
                Row(
                  children: [
                    Expanded(
                      child: _methodButton(
                        title: 'Password',
                        selected: !_useOtp,
                        onTap: () {
                          setState(() => _useOtp = false);
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _methodButton(
                        title: 'OTP',
                        selected: _useOtp,
                        onTap: () {
                          setState(() => _useOtp = true);
                        },
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 28),

                if (!_useOtp) ...[
                  const Text(
                    'Email or Mobile Number',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: AppColors.darkNavy,
                    ),
                  ),

                  const SizedBox(height: 10),

                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: _inputDecoration(
                      hint: 'Enter email or mobile number',
                      icon: Icons.person_outline_rounded,
                    ),
                    validator: _validateLoginIdentifier,
                  ),

                  const SizedBox(height: 22),

                  const Text(
                    'Password',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: AppColors.darkNavy,
                    ),
                  ),

                  const SizedBox(height: 10),

                  TextFormField(
                    controller: _passwordController,
                    obscureText: _obscurePassword,
                    decoration: _inputDecoration(
                      hint: 'Enter your password',
                      icon: Icons.lock_outline_rounded,
                    ).copyWith(
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                        ),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.length < 8) {
                        return 'Password must contain at least 8 characters';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 12),

                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: _isLoading ? null : _resetPassword,
                      child: const Text('Forgot Password?'),
                    ),
                  ),
                ] else ...[
                  const Text(
                    'Mobile Number',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: AppColors.darkNavy,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Country code selector
                      Container(
                        height: 56,
                        width: 135,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          border: Border.all(
                            color: AppColors.border,
                          ),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: _selectedCountryCode,
                            isExpanded: true,
                            items: _countries.map((country) {
                              return DropdownMenuItem<String>(
                                value: country['code'],
                                child: Text(
                                  '${country['name']} (${country['code']})',
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontSize: 12),
                                ),
                              );
                            }).toList(),
                            onChanged: (value) {
                              if (value != null) {
                                setState(() {
                                  _selectedCountryCode = value;
                                });
                              }
                            },
                          ),
                        ),
                      ),

                      const SizedBox(width: 10),

                      // Phone number input
                      Expanded(
                        child: TextFormField(
                          controller: _phoneController,
                          keyboardType: TextInputType.phone,
                          maxLength: _selectedCountryCode == '+977'
                              ? 10
                              : 15,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          decoration: _inputDecoration(
                            hint: _selectedCountryCode == '+977'
                                ? '98XXXXXXXX'
                                : 'Mobile number',
                            icon: Icons.phone_outlined,
                          ).copyWith(
                            counterText: '',
                          ),
                          validator: _validatePhone,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  Text(
                    _selectedCountryCode == '+977'
                        ? 'Enter your 10-digit Nepal number starting with 96, 97 or 98.'
                        : 'Enter your mobile number without the country code.',
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 13,
                    ),
                  ),

                  const SizedBox(height: 12),

                  if (_verificationId == null) ...[
                    const Text(
                      'We will send a 6-digit verification code to your phone.',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 13,
                      ),
                    ),
                  ] else ...[
                    const Text(
                      'Enter the 6-digit verification code sent to your phone.',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _otpController,
                      keyboardType: TextInputType.number,
                      maxLength: 6,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                      decoration: _inputDecoration(
                        hint: 'Enter 6-digit OTP',
                        icon: Icons.lock_outline_rounded,
                      ).copyWith(counterText: ''),
                    ),
                  ],
                ],

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: _isLoading
                        ? null
                        : !_useOtp
                        ? _signIn
                        : _verificationId == null
                        ? _sendOtp
                        : _verifyOtp,
                    child: _isLoading
                        ? const SizedBox(
                      height: 22,
                      width: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                      ),
                    )
                        : Text(
                      _useOtp
                          ? _verificationId == null
                          ? 'Send OTP'
                          : 'Verify OTP'
                          : 'Sign In',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 28),

                Row(
                  children: [
                    const Expanded(child: Divider()),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                      ),
                      child: Text(
                        'OR',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    const Expanded(child: Divider()),
                  ],
                ),

                const SizedBox(height: 24),

                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      _showMessage(
                        'Google authentication will be connected later.',
                      );
                    },
                    icon: const Icon(
                      Icons.g_mobiledata_rounded,
                      size: 30,
                    ),
                    label: const Text('Continue with Google'),
                  ),
                ),

                const SizedBox(height: 28),

                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Don't have an account?",
                        style: TextStyle(
                          color: AppColors.textSecondary,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SignUpScreen(),
                            ),
                          );
                        },
                        child: const Text(
                          'Sign Up',
                          style: TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _methodButton({
    required String title,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        backgroundColor: selected
            ? AppColors.lightBlue
            : AppColors.background,
        foregroundColor: AppColors.primary,
        side: BorderSide(
          color: selected
              ? AppColors.primary
              : AppColors.border,
        ),
        minimumSize: const Size(0, 48),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: Text(title),
    );
  }

  InputDecoration _inputDecoration({
    required String hint,
    required IconData icon,
  }) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(
        icon,
        color: AppColors.textSecondary,
      ),
      filled: true,
      fillColor: AppColors.surface,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(
          color: AppColors.border,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(
          color: AppColors.primary,
          width: 1.5,
        ),
      ),
    );
  }
}
