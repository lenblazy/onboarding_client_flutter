import "package:core_flutter/core.dart";
import "package:injectable/injectable.dart";

import "../../model/model.dart";
import "../onboarding_repository.dart";

abstract class OnboardingUseCase with UseCase<List<Onboarding>, void> {
  @override
  Future<List<Onboarding>> call(void params);
}

@Injectable(as: OnboardingUseCase)
class DefaultOnboardingUseCase extends OnboardingUseCase {
  DefaultOnboardingUseCase(this.repository);

  final OnboardingRepository repository;

  @override
  Future<List<Onboarding>> call(void params) => repository.onboardingItems();
}
