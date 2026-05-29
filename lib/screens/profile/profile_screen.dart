import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../theme/app_theme.dart';
import '../../widgets/butterfly_logo.dart';
import '../onboarding/onboarding_controller.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final profile = context.watch<OnboardingController>().profile;

    return Scaffold(
      backgroundColor: AppColors.kBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppTheme.screenPadding),
          child: Column(
            children: [
              const ButterflyLogo(size: 64),
              const SizedBox(height: 16),
              Text(profile.name, style: AppTextStyles.kHeading1),
              Text(profile.email, style: AppTextStyles.kBodyMedium),
              const SizedBox(height: AppTheme.sectionSpacing),
              _ProfileTile(
                icon: Icons.person_outline,
                title: 'Personal Information',
                onTap: () => context.go('/onboarding/1'),
              ),
              _ProfileTile(
                icon: Icons.health_and_safety_outlined,
                title: 'Health Goals',
                onTap: () => context.go('/onboarding/2'),
              ),
              _ProfileTile(
                icon: Icons.lock_outline,
                title: 'Privacy & Data',
                onTap: () {},
              ),
              _ProfileTile(
                icon: Icons.logout,
                title: 'Log Out',
                onTap: () => context.go('/welcome'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileTile extends StatelessWidget {
  const _ProfileTile({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: AppColors.kSurface,
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
      ),
      child: ListTile(
        leading: Icon(icon, color: AppColors.kPrimary),
        title: Text(title, style: AppTextStyles.kBodyLarge),
        trailing: const Icon(Icons.chevron_right, color: AppColors.kTextHint),
        onTap: onTap,
      ),
    );
  }
}
