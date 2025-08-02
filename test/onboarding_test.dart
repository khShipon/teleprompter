import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:prompter_pal/services/onboarding_service.dart';

void main() {
  group('Onboarding Service Tests', () {
    setUp(() {
      // Set up SharedPreferences for testing
      SharedPreferences.setMockInitialValues({});
    });

    test('Initial onboarding status should be false', () async {
      final isComplete = await OnboardingService.isOnboardingComplete();
      expect(isComplete, false);
    });

    test('Initial tutorial status should be false', () async {
      final isShown = await OnboardingService.isTutorialShown();
      expect(isShown, false);
    });

    test('Can mark onboarding as complete', () async {
      await OnboardingService.completeOnboarding();
      final isComplete = await OnboardingService.isOnboardingComplete();
      expect(isComplete, true);
    });

    test('Can mark tutorial as shown', () async {
      await OnboardingService.markTutorialShown();
      final isShown = await OnboardingService.isTutorialShown();
      expect(isShown, true);
    });
  });
}
