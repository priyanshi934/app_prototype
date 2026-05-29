import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../theme/app_theme.dart';
import '../onboarding/onboarding_controller.dart';

class InsightsScreen extends StatelessWidget {
  const InsightsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final profile = context.watch<OnboardingController>().profile;

    return Scaffold(
      backgroundColor: AppColors.kBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppTheme.screenPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Health Insights', style: AppTextStyles.kHeading1),
              const SizedBox(height: 8),
              Text(
                'Patterns from your recent data',
                style: AppTextStyles.kBodyMedium,
              ),
              const SizedBox(height: AppTheme.sectionSpacing),
              _InsightCard(
                title: 'Cycle Regularity',
                value: 'Moderately regular',
                detail: 'Based on ${profile.cycleLength}-day average cycle',
              ),
              const SizedBox(height: AppTheme.itemSpacing),
              _InsightCard(
                title: 'PMOS Risk Trend',
                value: '${profile.pmosRiskScore}% moderate',
                detail: 'Stable over the last 7 days',
              ),
              const SizedBox(height: AppTheme.itemSpacing),
              _InsightCard(
                title: 'Conditions Tracked',
                value: profile.conditions.join(', '),
                detail: 'Continue logging symptoms for better accuracy',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InsightCard extends StatelessWidget {
  const _InsightCard({
    required this.title,
    required this.value,
    required this.detail,
  });

  final String title;
  final String value;
  final String detail;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.kSurface,
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTextStyles.kBodySmall),
          const SizedBox(height: 8),
          Text(value, style: AppTextStyles.kHeading3),
          const SizedBox(height: 4),
          Text(detail, style: AppTextStyles.kBodyMedium),
        ],
      ),
    );
  }
}
