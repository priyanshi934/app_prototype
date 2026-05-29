import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../theme/app_theme.dart';
import '../../widgets/onboarding_scaffold.dart';
import '../../widgets/section_header.dart';
import '../../widgets/valkryia_chip.dart';
import 'onboarding_controller.dart';

class Step4Lifestyle extends StatelessWidget {
  const Step4Lifestyle({super.key});

  static const _shifts = [
    'Cooking',
    'Stress levels',
    'Diet changes',
    'Hair loss',
    'Skin changes',
    'Other',
  ];

  static const _protectionOptions = [
    'Practiced',
    'Unpracticed',
    'None',
  ];

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<OnboardingController>();
    final data = controller.data;

    return OnboardingScaffold(
      step: 4,
      heading: 'Your Daily Lifestyle',
      continueEnabled: data.contraceptionUsed != null,
      onContinue: () => context.go('/onboarding/5'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            title: 'Sleep',
            subtitle: '${data.sleepHours.round()} hours per night',
          ),
          Slider(
            value: data.sleepHours,
            min: 4,
            max: 10,
            divisions: 6,
            label: '${data.sleepHours.round()} hrs',
            activeColor: AppColors.kPrimary,
            onChanged: (v) => controller.patch((d) => d.sleepHours = v),
          ),
          const SizedBox(height: AppTheme.sectionSpacing),
          const SectionHeader(title: 'Major Lifestyle Shifts'),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _shifts.map((s) {
              return ValkryiaChip(
                label: s,
                selected: data.lifestyleShifts.contains(s),
                onSelected: (v) {
                  controller.patch((d) {
                    if (v) {
                      d.lifestyleShifts.add(s);
                    } else {
                      d.lifestyleShifts.remove(s);
                    }
                  });
                },
              );
            }).toList(),
          ),
          const SizedBox(height: AppTheme.sectionSpacing),
          const SectionHeader(title: 'Reproductive Health'),
          const SizedBox(height: 12),
          Text('Contraception used?', style: AppTextStyles.kBodyMedium),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: ValkryiaChip(
                  label: 'Yes',
                  selected: data.contraceptionUsed == true,
                  onSelected: (_) =>
                      controller.patch((d) => d.contraceptionUsed = true),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ValkryiaChip(
                  label: 'No',
                  selected: data.contraceptionUsed == false,
                  onSelected: (_) =>
                      controller.patch((d) => d.contraceptionUsed = false),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.itemSpacing),
          Text('Protection status', style: AppTextStyles.kBodyMedium),
          const SizedBox(height: 8),
          ..._protectionOptions.map((opt) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: ValkryiaChip(
                label: opt,
                selected: data.protectionStatus == opt,
                onSelected: (_) =>
                    controller.patch((d) => d.protectionStatus = opt),
              ),
            );
          }),
        ],
      ),
    );
  }
}
