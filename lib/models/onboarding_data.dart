class OnboardingData {
  String fullName;
  DateTime? dateOfBirth;
  String heightCm;
  String weightKg;
  Set<String> healthGoals;
  bool? periodsRegular;
  String cycleLengthDays;
  DateTime? lastPeriodDate;
  Set<String> medicalConditions;
  String activityLevel;
  double stressLevel;
  double sleepHours;
  Set<String> lifestyleShifts;
  bool? contraceptionUsed;
  String protectionStatus;
  bool consentDataProcessing;
  bool agreeTerms;

  OnboardingData({
    this.fullName = '',
    this.dateOfBirth,
    this.heightCm = '',
    this.weightKg = '',
    Set<String>? healthGoals,
    this.periodsRegular,
    this.cycleLengthDays = '28',
    this.lastPeriodDate,
    Set<String>? medicalConditions,
    this.activityLevel = 'Moderate',
    this.stressLevel = 5,
    this.sleepHours = 7,
    Set<String>? lifestyleShifts,
    this.contraceptionUsed,
    this.protectionStatus = 'None',
    this.consentDataProcessing = false,
    this.agreeTerms = false,
  })  : healthGoals = healthGoals ?? {},
        medicalConditions = medicalConditions ?? {},
        lifestyleShifts = lifestyleShifts ?? {};

  OnboardingData copyWith({
    String? fullName,
    DateTime? dateOfBirth,
    String? heightCm,
    String? weightKg,
    Set<String>? healthGoals,
    bool? periodsRegular,
    String? cycleLengthDays,
    DateTime? lastPeriodDate,
    Set<String>? medicalConditions,
    String? activityLevel,
    double? stressLevel,
    double? sleepHours,
    Set<String>? lifestyleShifts,
    bool? contraceptionUsed,
    String? protectionStatus,
    bool? consentDataProcessing,
    bool? agreeTerms,
  }) {
    return OnboardingData(
      fullName: fullName ?? this.fullName,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      heightCm: heightCm ?? this.heightCm,
      weightKg: weightKg ?? this.weightKg,
      healthGoals: healthGoals ?? Set.from(this.healthGoals),
      periodsRegular: periodsRegular ?? this.periodsRegular,
      cycleLengthDays: cycleLengthDays ?? this.cycleLengthDays,
      lastPeriodDate: lastPeriodDate ?? this.lastPeriodDate,
      medicalConditions:
          medicalConditions ?? Set.from(this.medicalConditions),
      activityLevel: activityLevel ?? this.activityLevel,
      stressLevel: stressLevel ?? this.stressLevel,
      sleepHours: sleepHours ?? this.sleepHours,
      lifestyleShifts: lifestyleShifts ?? Set.from(this.lifestyleShifts),
      contraceptionUsed: contraceptionUsed ?? this.contraceptionUsed,
      protectionStatus: protectionStatus ?? this.protectionStatus,
      consentDataProcessing:
          consentDataProcessing ?? this.consentDataProcessing,
      agreeTerms: agreeTerms ?? this.agreeTerms,
    );
  }
}
