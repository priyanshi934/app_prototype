import 'package:flutter/foundation.dart';

import '../../models/onboarding_data.dart';
import '../../models/user_profile.dart';

class OnboardingController extends ChangeNotifier {
  OnboardingData data = OnboardingData();
  UserProfile? savedProfile;

  void updateData(OnboardingData newData) {
    data = newData;
    notifyListeners();
  }

  void patch(void Function(OnboardingData d) fn) {
    fn(data);
    notifyListeners();
  }

  void finishSetup() {
    savedProfile = UserProfile.dummy(onboarding: data);
    notifyListeners();
  }

  UserProfile get profile =>
      savedProfile ?? UserProfile.dummy(onboarding: data);
}
