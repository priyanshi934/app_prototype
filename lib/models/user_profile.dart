import 'onboarding_data.dart';

class UserProfile {
  final String name;
  final String email;
  final int pmosRiskScore;
  final int cycleDay;
  final int cycleLength;
  final DateTime lastPeriodDate;
  final Set<String> conditions;
  final OnboardingData? onboardingData;

  const UserProfile({
    this.name = 'Priya',
    this.email = 'priya@example.com',
    this.pmosRiskScore = 68,
    this.cycleDay = 14,
    this.cycleLength = 28,
    required this.lastPeriodDate,
    this.conditions = const {'PMOS', 'Thyroid'},
    this.onboardingData,
  });

  static UserProfile dummy({OnboardingData? onboarding}) {
    return UserProfile(
      name: onboarding?.fullName.isNotEmpty == true
          ? onboarding!.fullName
          : 'Priya',
      lastPeriodDate: DateTime.now().subtract(const Duration(days: 12)),
      onboardingData: onboarding,
    );
  }

  String get riskLabel {
    if (pmosRiskScore <= 33) return 'Low Risk';
    if (pmosRiskScore <= 66) return 'Moderate Risk';
    return 'High Risk';
  }

  DateTime get nextPeriodDate =>
      lastPeriodDate.add(Duration(days: cycleLength));

  int get daysUntilNextPeriod =>
      nextPeriodDate.difference(DateTime.now()).inDays;
}
