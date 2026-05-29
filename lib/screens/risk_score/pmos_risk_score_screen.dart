import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../theme/app_theme.dart';
import '../onboarding/onboarding_controller.dart';

class PmosRiskScoreScreen extends StatelessWidget {
  const PmosRiskScoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final score = context.watch<OnboardingController>().profile.pmosRiskScore;
    final riskLabel = score <= 33
        ? 'Low Risk'
        : score <= 66
            ? 'Moderate Risk'
            : 'High Risk';
    final riskColor = score <= 33
        ? AppColors.kSuccess
        : score <= 66
            ? AppColors.kWarning
            : AppColors.kError;

    return Scaffold(
      backgroundColor: AppColors.kBackground,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: Text('Your PMOS Risk Score', style: AppTextStyles.kHeading3),
        centerTitle: false,
        titleSpacing: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppTheme.screenPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: SizedBox(
                width: 220,
                height: 220,
                child: CustomPaint(
                  painter: _RiskGaugePainter(score: score.toDouble()),
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '$score%',
                          style: AppTextStyles.kDisplayLarge.copyWith(
                            color: AppColors.kPrimary,
                            fontSize: 40,
                          ),
                        ),
                        Text(
                          riskLabel,
                          style: AppTextStyles.kHeading3.copyWith(
                            color: riskColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppTheme.sectionSpacing),
            Text('What this means', style: AppTextStyles.kHeading2),
            const SizedBox(height: 12),
            const _Bullet(
              'Your inputs suggest metabolic and hormonal patterns commonly associated with PMOS.',
            ),
            const _Bullet(
              'Moderate risk indicates you may benefit from lifestyle adjustments and clinical follow-up.',
            ),
            const _Bullet(
              'Tracking symptoms over time will help refine this assessment.',
            ),
            const SizedBox(height: AppTheme.sectionSpacing),
            Text('Risk Tier Breakdown', style: AppTextStyles.kHeading3),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _TierChip(
                  label: 'Low (0–33%)',
                  color: AppColors.kSuccess,
                  highlighted: score <= 33,
                ),
                _TierChip(
                  label: 'Moderate (34–66%)',
                  color: AppColors.kWarning,
                  highlighted: score > 33 && score <= 66,
                ),
                _TierChip(
                  label: 'High (67–100%)',
                  color: AppColors.kError,
                  highlighted: score > 66,
                ),
              ],
            ),
            const SizedBox(height: AppTheme.sectionSpacing),
            Container(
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
                  Text('Next Steps', style: AppTextStyles.kHeading3),
                  const SizedBox(height: 12),
                  _NextStep(icon: Icons.medical_services_outlined, text: 'Consult a gynecologist'),
                  _NextStep(icon: Icons.track_changes, text: 'Track your symptoms daily'),
                  _NextStep(icon: Icons.self_improvement_outlined, text: 'Review your lifestyle inputs'),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'This score is based on your inputs and is not a medical diagnosis.',
              style: AppTextStyles.kCaption.copyWith(fontStyle: FontStyle.italic),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _RiskGaugePainter extends CustomPainter {
  _RiskGaugePainter({required this.score});

  final double score;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 12;
    const startAngle = math.pi * 0.75;
    const sweepAngle = math.pi * 1.5;

    final bgPaint = Paint()
      ..color = AppColors.kDivider
      ..style = PaintingStyle.stroke
      ..strokeWidth = 14
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      bgPaint,
    );

    const segments = 60;
    for (var i = 0; i < segments; i++) {
      final t = i / segments;
      final color = Color.lerp(
        AppColors.kSuccess,
        AppColors.kWarning,
        t * 2,
      )!;
      final segmentColor = t > 0.5
          ? Color.lerp(AppColors.kWarning, AppColors.kError, (t - 0.5) * 2)!
          : color;
      final segmentSweep = sweepAngle / segments;
      final paint = Paint()
        ..color = segmentColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 14
        ..strokeCap = StrokeCap.butt;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle + segmentSweep * i,
        segmentSweep * 0.95,
        false,
        paint,
      );
    }

    final progress = (score / 100) * sweepAngle;
    final indicatorPaint = Paint()
      ..color = AppColors.kPrimary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 16
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      progress,
      false,
      indicatorPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _RiskGaugePainter oldDelegate) =>
      oldDelegate.score != score;
}

class _Bullet extends StatelessWidget {
  const _Bullet(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• ', style: TextStyle(color: AppColors.kPrimary)),
          Expanded(child: Text(text, style: AppTextStyles.kBodyMedium)),
        ],
      ),
    );
  }
}

class _TierChip extends StatelessWidget {
  const _TierChip({
    required this.label,
    required this.color,
    required this.highlighted,
  });

  final String label;
  final Color color;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: highlighted ? color.withValues(alpha: 0.15) : AppColors.kSurface,
        borderRadius: BorderRadius.circular(100),
        border: Border.all(
          color: highlighted ? color : AppColors.kDivider,
          width: highlighted ? 2 : 1,
        ),
      ),
      child: Text(
        label,
        style: AppTextStyles.kBodySmall.copyWith(
          color: highlighted ? color : AppColors.kTextSecondary,
          fontWeight: highlighted ? FontWeight.w600 : FontWeight.w400,
        ),
      ),
    );
  }
}

class _NextStep extends StatelessWidget {
  const _NextStep({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(icon, color: AppColors.kPrimary, size: 22),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: AppTextStyles.kBodyMedium)),
        ],
      ),
    );
  }
}
