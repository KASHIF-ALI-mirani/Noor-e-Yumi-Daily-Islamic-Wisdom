import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../models/user_model.dart';
import '../../services/auth_service.dart';
import '../../services/firestore_service.dart';
import '../../services/validators.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/auth_header.dart';

/// ---------------------------------------------------------------------
/// SignUpScreen — creates a Firebase Auth account + Firestore profile.
///
/// Security notes:
///  • Password is NEVER written to Firestore or logged anywhere — it
///    only ever goes to FirebaseAuth, which hashes/stores it securely.
///  • Email is normalized (trim + lowercase) before every use so the
///    same address always maps to the same account.
///  • All Firebase error codes are translated through AuthService into
///    generic, non-revealing messages (see auth_service.dart).
///  • If the Firestore profile write fails AFTER the Auth account was
///    created, we still navigate forward — the profile can be created
///    lazily on next login (see LoginScreen) instead of leaving the
///    user stuck on a half-failed signup.
/// ---------------------------------------------------------------------
class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  final _authService = AuthService();
  final _firestoreService = FirestoreService();

  bool _obscurePassword = true;
  bool _agreedToTerms = false;
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _createAccount() async {
    // Hide any previous error and dismiss the keyboard.
    setState(() => _errorMessage = null);
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) return;

    if (!_agreedToTerms) {
      setState(() => _errorMessage = 'Barah-e-meherbani Terms & Conditions qabool karein.');
      return;
    }

    setState(() => _isLoading = true);

    final name = _nameController.text.trim();
    final email = Validators.normalizeEmail(_emailController.text);
    final password = _passwordController.text; // not trimmed: spaces are valid in passwords

    try {
      final credential = await _authService.signUp(
        email: email,
        password: password,
        displayName: name,
      );

      final uid = credential.user!.uid;

      try {
        await _firestoreService.createUserProfile(
          UserModel(uid: uid, name: name, email: email),
        );
      } catch (_) {
        // Non-fatal: the Auth account exists; the profile doc can be
        // (re)created next time this user's data is read. We deliberately
        // don't block the user's flow on this secondary write.
      }

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Account successfully ban gaya!')),
      );
      Navigator.of(context).pushReplacementNamed('/home');
    } on AuthFailure catch (e) {
      if (!mounted) return;
      setState(() => _errorMessage = e.message);
    } catch (_) {
      if (!mounted) return;
      setState(() => _errorMessage = 'Kuch ghalat ho gaya. Dobara koshish karein.');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const AuthHeader(),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppDimens.screenPadding,
                  28,
                  AppDimens.screenPadding,
                  24,
                ),
                child: Form(
                  key: _formKey,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('نیا اکاؤنٹ', textAlign: TextAlign.right, style: AppTextStyles.heading),
                      const SizedBox(height: 6),
                      const Text('Aaj se apna safar shuru karein', style: AppTextStyles.subheading),
                      const SizedBox(height: 24),

                      AppTextField(
                        label: 'Poora naam',
                        controller: _nameController,
                        hint: 'Aapka naam',
                        icon: Icons.person_outline,
                        textInputAction: TextInputAction.next,
                        autofillHints: const [AutofillHints.name],
                        validator: Validators.name,
                      ),
                      const SizedBox(height: 18),

                      AppTextField(
                        label: 'Email address',
                        controller: _emailController,
                        hint: 'user@email.com',
                        icon: Icons.mail_outline,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        autofillHints: const [AutofillHints.email],
                        validator: Validators.email,
                      ),
                      const SizedBox(height: 18),

                      AppTextField(
                        label: 'Password',
                        controller: _passwordController,
                        hint: '••••••••',
                        icon: Icons.lock_outline,
                        obscureText: _obscurePassword,
                        textInputAction: TextInputAction.done,
                        autofillHints: const [AutofillHints.newPassword],
                        validator: Validators.newPassword,
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                            color: AppColors.hintGrey,
                          ),
                          onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                        ),
                      ),
                      const SizedBox(height: 18),

                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Checkbox(
                            value: _agreedToTerms,
                            onChanged: (value) => setState(() => _agreedToTerms = value ?? false),
                          ),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(top: 12),
                              child: RichText(
                                text: const TextSpan(
                                  style: TextStyle(color: AppColors.textDark, fontSize: 14),
                                  children: [
                                    TextSpan(text: 'Main '),
                                    TextSpan(
                                      text: 'Terms & Conditions',
                                      style: TextStyle(
                                        color: AppColors.darkGreen,
                                        fontWeight: FontWeight.bold,
                                        decoration: TextDecoration.underline,
                                      ),
                                    ),
                                    TextSpan(text: ' se mutafiq hun'),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      if (_errorMessage != null) ...[
                        const SizedBox(height: 8),
                        Text(_errorMessage!, style: AppTextStyles.errorText),
                      ],

                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: _isLoading ? null : _createAccount,
                        child: _isLoading
                            ? const SizedBox(
                                height: 22,
                                width: 22,
                                child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.5),
                              )
                            : const Text('Account banayein'),
                      ),
                      const SizedBox(height: 18),

                      Center(
                        child: RichText(
                          text: TextSpan(
                            style: const TextStyle(color: AppColors.hintGrey, fontSize: 14),
                            children: [
                              const TextSpan(text: 'Pehle se account hai? '),
                              TextSpan(
                                text: 'Login karein',
                                style: AppTextStyles.link,
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    if (!_isLoading) {
                                      Navigator.of(context).pushReplacementNamed('/login');
                                    }
                                  },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}