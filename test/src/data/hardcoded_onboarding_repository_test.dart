import "package:flutter_test/flutter_test.dart";
import "package:onboarding_client_flutter/src/data/hardcoded_onboarding_repository.dart";
import "package:onboarding_client_flutter/src/domain/model/onboarding/onboarding.dart";

void main() {
  group("HardcodedOnboardingRepository", () {
    test("returns the hardcoded onboarding items", () async {
      final repository = HardcodedOnboardingRepository();

      final items = await repository.onboardingItems();

      expect(items, hasLength(3));
      expect(items, isNot(same(await repository.onboardingItems())));
      expect(
        items,
        [
          isA<Onboarding>()
              .having((item) => item.title, "title", "Easy Fund Transfer")
              .having(
                (item) => item.subTitle,
                "subTitle",
                "Reference site about Lorem Ipsum, giving information origins as well as a random",
              ),
          isA<Onboarding>()
              .having((item) => item.title, "title", "Secure Mobile Banking")
              .having(
                (item) => item.subTitle,
                "subTitle",
                "Reference site about Lorem Ipsum, giving information origins as well as a random",
              ),
          isA<Onboarding>()
              .having((item) => item.title, "title", "Easy Fund Transfer")
              .having(
                (item) => item.subTitle,
                "subTitle",
                "Reference site about Lorem Ipsum, giving information origins as well as a random",
              ),
        ],
      );
    });

    test("OnboardingData.get returns a defensive copy", () async {
      final firstResult = await OnboardingData.get();
      firstResult.removeLast();

      final secondResult = await OnboardingData.get();

      expect(secondResult, hasLength(3));
    });
  });
}
