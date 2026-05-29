import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../theme/app_theme.dart';
import '../../widgets/dismiss_keyboard.dart';
import '../../widgets/valkryia_button.dart';
import '../../widgets/valkryia_input.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _mobileController = TextEditingController();
  final _passwordController = TextEditingController();
  final _dobController = TextEditingController();
  DateTime? _dob;
  bool _termsAccepted = false;
  bool _loading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _mobileController.dispose();
    _passwordController.dispose();
    _dobController.dispose();
    super.dispose();
  }

  double get _passwordStrength {
    final p = _passwordController.text;
    if (p.isEmpty) return 0;
    var score = 0.0;
    if (p.length >= 8) score += 0.33;
    if (RegExp(r'[A-Z]').hasMatch(p)) score += 0.33;
    if (RegExp(r'[0-9!@#\$%^&*]').hasMatch(p)) score += 0.34;
    return score.clamp(0, 1);
  }

  String get _strengthLabel {
    if (_passwordStrength < 0.34) return 'Weak';
    if (_passwordStrength < 0.67) return 'Medium';
    return 'Strong';
  }

  Future<void> _pickDob() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(primary: AppColors.kPrimary),
        ),
        child: child!,
      ),
    );
    if (picked != null) {
      setState(() {
        _dob = picked;
        _dobController.text = DateFormat('dd MMM yyyy').format(picked);
      });
    }
  }

  Future<void> _signUp() async {
    if (!_formKey.currentState!.validate() || !_termsAccepted) return;
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 800));
    if (!mounted) return;
    setState(() => _loading = false);
    context.go('/onboarding/1');
  }

  @override
  Widget build(BuildContext context) {
    return DismissKeyboard(
      child: Scaffold(
        backgroundColor: AppColors.kBackground,
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.pop(),
          ),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppTheme.screenPadding),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('New Account', style: AppTextStyles.kHeading1),
                  const SizedBox(height: 32),
                  ValkryiaInput(
                    label: 'Full Name',
                    controller: _nameController,
                    validator: (v) =>
                        v == null || v.isEmpty ? 'Required' : null,
                  ),
                  const SizedBox(height: AppTheme.itemSpacing),
                  ValkryiaInput(
                    label: 'Email',
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    validator: (v) =>
                        v == null || !v.contains('@') ? 'Invalid email' : null,
                  ),
                  const SizedBox(height: AppTheme.itemSpacing),
                  ValkryiaInput(
                    label: 'Mobile Number',
                    controller: _mobileController,
                    keyboardType: TextInputType.phone,
                    validator: (v) =>
                        v == null || v.length < 10 ? 'Invalid number' : null,
                  ),
                  const SizedBox(height: AppTheme.itemSpacing),
                  ValkryiaInput(
                    label: 'Date of Birth',
                    readOnly: true,
                    onTap: _pickDob,
                    controller: _dobController,
                    suffix: const Icon(Icons.calendar_today_outlined, size: 20),
                    validator: (_) => _dob == null ? 'Required' : null,
                  ),
                  const SizedBox(height: AppTheme.itemSpacing),
                  ValkryiaInput(
                    label: 'Password',
                    controller: _passwordController,
                    obscureText: true,
                    onChanged: (_) => setState(() {}),
                    validator: (v) =>
                        v == null || v.length < 8 ? 'Min 8 characters' : null,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: _passwordStrength,
                            minHeight: 4,
                            backgroundColor: AppColors.kDivider,
                            color: AppColors.kPrimary,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        _strengthLabel,
                        style: AppTextStyles.kCaption.copyWith(
                          color: AppColors.kPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppTheme.sectionSpacing),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Checkbox(
                        value: _termsAccepted,
                        onChanged: (v) =>
                            setState(() => _termsAccepted = v ?? false),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 12),
                          child: Text(
                            'I agree to the Privacy Policy and Terms of Service',
                            style: AppTextStyles.kBodyMedium,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppTheme.sectionSpacing),
                  ValkryiaButton(
                    label: 'Sign Up',
                    isLoading: _loading,
                    enabled: _termsAccepted,
                    onPressed: _signUp,
                  ),
                  const SizedBox(height: 24),
                  Center(
                    child: GestureDetector(
                      onTap: () => context.push('/login'),
                      child: Text.rich(
                        TextSpan(
                          text: 'Already have an account? ',
                          style: AppTextStyles.kBodyMedium,
                          children: [
                            TextSpan(
                              text: 'Log in',
                              style: AppTextStyles.kBodyMedium.copyWith(
                                color: AppColors.kPrimary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
