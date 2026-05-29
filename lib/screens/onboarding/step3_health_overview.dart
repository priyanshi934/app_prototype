import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../theme/app_theme.dart';
import '../../widgets/onboarding_scaffold.dart';
import '../../widgets/section_header.dart';
import '../../widgets/valkryia_chip.dart';
import '../../widgets/valkryia_input.dart';
import 'onboarding_controller.dart';

class Step3HealthOverview extends StatefulWidget {
  const Step3HealthOverview({super.key});

  @override
  State<Step3HealthOverview> createState() => _Step3HealthOverviewState();
}

class _Step3HealthOverviewState extends State<Step3HealthOverview> {
  static const _conditions = [
    'PMOS',
    'Thyroid',
    'Diabetes',
    'Anemia',
    'PMDD',
    'Arthritis',
    'Depression',
    'Hypertension',
    'UTI/YI',
    'Bleeding disorders',
    'Cancer',
    'Endometriosis',
  ];

  static const _activityLevels = ['Low', 'Moderate', 'High'];

  late final TextEditingController _cycleLengthController;
  late final TextEditingController _lastPeriodController;

  @override
  void initState() {
    super.initState();
    final data = context.read<OnboardingController>().data;
    _cycleLengthController =
        TextEditingController(text: data.cycleLengthDays);
    _lastPeriodController = TextEditingController(
      text: data.lastPeriodDate != null
          ? DateFormat('dd MMM yyyy').format(data.lastPeriodDate!)
          : '',
    );
  }

  @override
  void dispose() {
    _cycleLengthController.dispose();
    _lastPeriodController.dispose();
    super.dispose();
  }

  String _stressEmoji(double v) {
    if (v <= 3) return '😌';
    if (v <= 6) return '😐';
    if (v <= 8) return '😟';
    return '😰';
  }

  Future<void> _pickLastPeriod(OnboardingController controller) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: controller.data.lastPeriodDate ?? DateTime.now(),
      firstDate: DateTime.now().subtract(const Duration(days: 90)),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      controller.patch((d) => d.lastPeriodDate = picked);
      _lastPeriodController.text = DateFormat('dd MMM yyyy').format(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<OnboardingController>();
    final data = controller.data;

    return OnboardingScaffold(
      step: 3,
      heading: 'Your Health Overview',
      continueEnabled:
          data.periodsRegular != null && data.lastPeriodDate != null,
      onContinue: () {
        controller.patch((d) {
          d.cycleLengthDays = _cycleLengthController.text.trim();
        });
        context.go('/onboarding/4');
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: 'Cycle Info'),
          const SizedBox(height: 12),
          Text('Are your periods regular?', style: AppTextStyles.kBodyMedium),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: ValkryiaChip(
                  label: 'Yes',
                  selected: data.periodsRegular == true,
                  onSelected: (_) =>
                      controller.patch((d) => d.periodsRegular = true),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ValkryiaChip(
                  label: 'No',
                  selected: data.periodsRegular == false,
                  onSelected: (_) =>
                      controller.patch((d) => d.periodsRegular = false),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.itemSpacing),
          ValkryiaInput(
            label: 'Cycle length (days)',
            controller: _cycleLengthController,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          ),
          const SizedBox(height: AppTheme.itemSpacing),
          ValkryiaInput(
            label: 'When was your last period?',
            controller: _lastPeriodController,
            readOnly: true,
            onTap: () => _pickLastPeriod(controller),
            suffix: const Icon(Icons.calendar_today_outlined, size: 20),
          ),
          const SizedBox(height: AppTheme.sectionSpacing),
          const SectionHeader(title: 'Medical Conditions'),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _conditions.map((c) {
              return ValkryiaChip(
                label: c,
                selected: data.medicalConditions.contains(c),
                onSelected: (v) {
                  controller.patch((d) {
                    if (v) {
                      d.medicalConditions.add(c);
                    } else {
                      d.medicalConditions.remove(c);
                    }
                  });
                },
              );
            }).toList(),
          ),
          const SizedBox(height: AppTheme.sectionSpacing),
          const SectionHeader(title: 'Activity Level'),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
              color: AppColors.kSurface,
              borderRadius: BorderRadius.circular(AppTheme.inputRadius),
            ),
            child: Row(
              children: _activityLevels.map((level) {
                final selected = data.activityLevel == level;
                return Expanded(
                  child: GestureDetector(
                    onTap: () =>
                        controller.patch((d) => d.activityLevel = level),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.all(4),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: selected
                            ? AppColors.kPrimary
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        level,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.kBodyMedium.copyWith(
                          color: selected
                              ? Colors.white
                              : AppColors.kTextSecondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: AppTheme.sectionSpacing),
          SectionHeader(
            title: 'Stress Level',
            subtitle: '${data.stressLevel.round()}/10 ${_stressEmoji(data.stressLevel)}',
          ),
          Slider(
            value: data.stressLevel,
            min: 1,
            max: 10,
            divisions: 9,
            activeColor: AppColors.kPrimary,
            onChanged: (v) => controller.patch((d) => d.stressLevel = v),
          ),
        ],
      ),
    );
  }
}
