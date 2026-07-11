import "package:flutter_test/flutter_test.dart";
import "package:onboarding_client_flutter/src/domain/model/onboarding/onboarding.dart";
import "package:onboarding_client_flutter/src/domain/repository/onboarding_repository.dart";
import "package:onboarding_client_flutter/src/domain/repository/use_case/onboarding_use_case.dart";

class _FakeOnboardingRepository implements OnboardingRepository {
  _FakeOnboardingRepository(this.items);

  final List<Onboarding> items;
  int callCount = 0;

  @override
  Future<List<Onboarding>> onboardingItems() async {
    callCount += 1;
    return items;
  }
}

void main() {
  test("DefaultOnboardingUseCase delegates to the repository", () async {
    final expectedItems = [
      const Onboarding(title: "One", subTitle: "First"),
      const Onboarding(title: "Two", subTitle: "Second"),
    ];
    final repository = _FakeOnboardingRepository(expectedItems);
    final useCase = DefaultOnboardingUseCase(repository);

    final result = await useCase.call(null);

    expect(result, same(expectedItems));
    expect(repository.callCount, 1);
  });
}
