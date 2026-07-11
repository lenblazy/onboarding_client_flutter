import '../model/model.dart';

abstract class OnboardingRepository {
  Future<List<Onboarding>> onboardingItems();
}
