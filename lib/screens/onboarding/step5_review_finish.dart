import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../theme/app_theme.dart';
import '../../widgets/onboarding_scaffold.dart';
import 'onboarding_controller.dart';

class Step5ReviewFinish extends StatefulWidget {
  const Step5ReviewFinish({super.key});

  @override
  State<Step5ReviewFinish> createState() => _Step5ReviewFinishState();
}

class _Step5ReviewFinishState extends State<Step5ReviewFinish> {
  bool _loading = false;

  Future<void> _finish() async {
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 600));
    if (!mounted) return;
    context.read<OnboardingController>().finishSetup();
    context.go('/dashboard');
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<OnboardingController>();
    final data = controller.data;
    final dateFormat = DateFormat('dd MMM yyyy');

    final canFinish = data.consentDataProcessing && data.agreeTerms;

    return OnboardingScaffold(
      step: 5,
      heading: 'Review & Finish',
      continueEnabled: canFinish,
      isLoading: _loading,
      onContinue: _finish,
      child: Column(
        children: [
          _SummaryCard(
            title: 'Personal Information',
            lines: [
              data.fullName.isNotEmpty ? data.fullName : 'Priya',
              if (data.dateOfBirth != null)
                dateFormat.format(data.dateOfBirth!),
              if (data.heightCm.isNotEmpty && data.weightKg.isNotEmpty)
                '${data.heightCm} cm · ${data.weightKg} kg',
            ],
            onEdit: () => context.go('/onboarding/1'),
          ),
          const SizedBox(height: AppTheme.itemSpacing),
          _SummaryCard(
            title: 'Health Goals',
            lines: data.healthGoals.isEmpty
                ? ['PMOS / PCOD Management']
                : data.healthGoals.toList(),
            onEdit: () => context.go('/onboarding/2'),
          ),
          const SizedBox(height: AppTheme.itemSpacing),
          _SummaryCard(
            title: 'Health Basics',
            lines: [
              'Periods: ${data.periodsRegular == true ? 'Regular' : data.periodsRegular == false ? 'Irregular' : '—'}',
              'Cycle: ${data.cycleLengthDays} days',
              if (data.lastPeriodDate != null)
                'Last period: ${dateFormat.format(data.lastPeriodDate!)}',
              if (data.medicalConditions.isNotEmpty)
                'Conditions: ${data.medicalConditions.join(', ')}',
              'Activity: ${data.activityLevel}',
              'Stress: ${data.stressLevel.round()}/10',
            ],
            onEdit: () => context.go('/onboarding/3'),
          ),
          const SizedBox(height: AppTheme.itemSpacing),
          _SummaryCard(
            title: 'Lifestyle',
            lines: [
              'Sleep: ${data.sleepHours.round()} hrs/night',
              if (data.lifestyleShifts.isNotEmpty)
                'Shifts: ${data.lifestyleShifts.join(', ')}',
              'Contraception: ${data.contraceptionUsed == true ? 'Yes' : data.contraceptionUsed == false ? 'No' : '—'}',
              'Protection: ${data.protectionStatus}',
            ],
            onEdit: () => context.go('/onboarding/4'),
          ),
          const SizedBox(height: AppTheme.sectionSpacing),
          Text('Content & Privacy', style: AppTextStyles.kHeading3),
          const SizedBox(height: 12),
          _CheckboxTile(
            value: data.consentDataProcessing,
            label:
                'I consent to data processing for personalized health insights',
            onChanged: (v) =>
                controller.patch((d) => d.consentDataProcessing = v ?? false),
          ),
          _CheckboxTile(
            value: data.agreeTerms,
            label: 'I agree to the Privacy Policy and Terms of Service',
            onChanged: (v) =>
                controller.patch((d) => d.agreeTerms = v ?? false),
          ),
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.title,
    required this.lines,
    required this.onEdit,
  });

  final String title;
  final List<String> lines;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.kSurface,
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.kHeading3),
                const SizedBox(height: 8),
                ...lines.map(
                  (l) => Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text(l, style: AppTextStyles.kBodyMedium),
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.edit_outlined, color: AppColors.kPrimary),
            onPressed: onEdit,
          ),
        ],
      ),
    );
  }
}

class _CheckboxTile extends StatelessWidget {
  const _CheckboxTile({
    required this.value,
    required this.label,
    required this.onChanged,
  });

  final bool value;
  final String label;
  final ValueChanged<bool?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Checkbox(value: value, onChanged: onChanged),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Text(label, style: AppTextStyles.kBodyMedium),
          ),
        ),
      ],
    );
  }
}
