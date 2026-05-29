import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../theme/app_theme.dart';
import '../../widgets/onboarding_scaffold.dart';
import '../../widgets/valkryia_chip.dart';
import 'onboarding_controller.dart';

class Step2HealthGoals extends StatelessWidget {
  const Step2HealthGoals({super.key});

  static const _goals = [
    '🩺 PMOS / PCOD Management',
    '📅 Period Tracking',
    '🤰 Pregnancy / Fertility Wellness',
    '👶 Post-birth Care',
  ];

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<OnboardingController>();
    final selected = controller.data.healthGoals;

    return OnboardingScaffold(
      step: 2,
      heading: 'What Can We Help You With?',
      continueEnabled: selected.isNotEmpty,
      onContinue: () => context.go('/onboarding/3'),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: _goals.map((goal) {
          final isSelected = selected.contains(goal);
          return SizedBox(
            width: (MediaQuery.sizeOf(context).width -
                    AppTheme.screenPadding * 2 -
                    8) /
                2,
            child: ValkryiaChip(
              label: goal,
              selected: isSelected,
              onSelected: (v) {
                controller.patch((d) {
                  if (v) {
                    d.healthGoals.add(goal);
                  } else {
                    d.healthGoals.remove(goal);
                  }
                });
              },
            ),
          );
        }).toList(),
      ),
    );
  }
}
