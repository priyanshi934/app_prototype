import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_theme.dart';
import 'dismiss_keyboard.dart';
import 'valkryia_button.dart';
import 'valkryia_progress_bar.dart';

class OnboardingScaffold extends StatelessWidget {
  const OnboardingScaffold({
    super.key,
    required this.step,
    required this.heading,
    required this.child,
    required this.onContinue,
    this.continueEnabled = true,
    this.isLoading = false,
  });

  final int step;
  final String heading;
  final Widget child;
  final VoidCallback onContinue;
  final bool continueEnabled;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return DismissKeyboard(
      child: Scaffold(
        backgroundColor: AppColors.kBackground,
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppTheme.screenPadding,
                  16,
                  AppTheme.screenPadding,
                  0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ValkryiaProgressBar(currentStep: step, totalSteps: 5),
                    const SizedBox(height: 8),
                    Text('Step $step of 5', style: AppTextStyles.kCaption),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppTheme.screenPadding),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(heading, style: AppTextStyles.kHeading1),
                      const SizedBox(height: 24),
                      child,
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(AppTheme.screenPadding),
                child: Row(
                  children: [
                    if (step > 1)
                      Expanded(
                        child: ValkryiaButton(
                          label: 'Back',
                          isOutlined: true,
                          onPressed: () =>
                              context.go('/onboarding/${step - 1}'),
                        ),
                      ),
                    if (step > 1) const SizedBox(width: 12),
                    Expanded(
                      flex: step > 1 ? 2 : 1,
                      child: ValkryiaButton(
                        label: step == 5 ? 'Finish Setup' : 'Continue',
                        enabled: continueEnabled,
                        isLoading: isLoading,
                        onPressed: onContinue,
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
}
