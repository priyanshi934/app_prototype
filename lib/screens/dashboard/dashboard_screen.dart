import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../theme/app_theme.dart';
import '../../models/user_profile.dart';
import '../../widgets/butterfly_logo.dart';
import '../onboarding/onboarding_controller.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final profile = context.watch<OnboardingController>().profile;
    final now = DateTime.now();
    final greeting = _greeting(now.hour);

    return Scaffold(
      backgroundColor: AppColors.kBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppTheme.screenPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$greeting, ${profile.name} 👋',
                style: AppTextStyles.kHeading2,
              ),
              const SizedBox(height: 4),
              Text(
                DateFormat('EEEE, MMMM d, yyyy').format(now),
                style: AppTextStyles.kBodySmall,
              ),
              const SizedBox(height: AppTheme.sectionSpacing),
              _HealthSnapshotCard(profile: profile),
              const SizedBox(height: AppTheme.sectionSpacing),
              Text('Quick Actions', style: AppTextStyles.kHeading3),
              const SizedBox(height: 12),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.35,
                children: [
                  _ActionTile(
                    icon: '🩺',
                    label: 'PMOS Risk Score',
                    onTap: () => context.push('/risk-score'),
                  ),
                  _ActionTile(
                    icon: '💬',
                    label: 'Ask Valkryia',
                    onTap: () => context.go('/chat'),
                  ),
                  _ActionTile(
                    icon: '📅',
                    label: 'Track Period',
                    onTap: () {},
                  ),
                  _ActionTile(
                    icon: '📊',
                    label: 'Health Insights',
                    onTap: () => context.go('/insights'),
                  ),
                ],
              ),
              const SizedBox(height: AppTheme.sectionSpacing),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.kAccentPink,
                  borderRadius: BorderRadius.circular(AppTheme.cardRadius),
                ),
                child: Text(
                  '"Balancing blood sugar and managing stress can significantly improve PMOS symptoms and cycle regularity."',
                  style: AppTextStyles.kBodyMedium.copyWith(
                    fontStyle: FontStyle.italic,
                    color: AppColors.kPrimary,
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _greeting(int hour) {
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }
}

class _HealthSnapshotCard extends StatelessWidget {
  const _HealthSnapshotCard({required this.profile});

  final UserProfile profile;

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('MMM d');
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.kSurface,
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Stack(
        children: [
          Positioned(
            right: 0,
            top: 0,
            child: Opacity(
              opacity: 0.15,
              child: ButterflyLogo(size: 48),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Health Snapshot', style: AppTextStyles.kHeading3),
              const SizedBox(height: 16),
              Text(
                'Day ${profile.cycleDay} of your cycle',
                style: AppTextStyles.kBodyLarge.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              _InfoRow(
                label: 'Last period',
                value: dateFormat.format(profile.lastPeriodDate),
              ),
              const SizedBox(height: 8),
              _InfoRow(
                label: 'Next predicted period',
                value:
                    'in ${profile.daysUntilNextPeriod} days (${dateFormat.format(profile.nextPeriodDate)})',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text('$label: ', style: AppTextStyles.kBodySmall),
        Expanded(
          child: Text(
            value,
            style: AppTextStyles.kBodyMedium.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final String icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.kSurface,
      borderRadius: BorderRadius.circular(AppTheme.cardRadius),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppTheme.cardRadius),
            boxShadow: AppTheme.cardShadow,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(icon, style: const TextStyle(fontSize: 28)),
              const SizedBox(height: 8),
              Text(
                label,
                style: AppTextStyles.kBodyMedium.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColors.kTextPrimary,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
