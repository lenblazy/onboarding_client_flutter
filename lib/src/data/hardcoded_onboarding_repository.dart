import "package:injectable/injectable.dart";

import "../domain/model/model.dart";
import "../domain/repository/onboarding_repository.dart";

@Injectable(as: OnboardingRepository)
class HardcodedOnboardingRepository implements OnboardingRepository {
  @override
  Future<List<Onboarding>> onboardingItems() async {
    return OnboardingData.get();
  }
}

class OnboardingData {
  static Future<List<Onboarding>> get() async {
    return List.of(<Onboarding>[
      const Onboarding(
        title: "Easy Fund Transfer",
        subTitle:
            "Reference site about Lorem Ipsum, giving information origins as well as a random",
      ),
      const Onboarding(
        title: "Secure Mobile Banking",
        subTitle:
            "Reference site about Lorem Ipsum, giving information origins as well as a random",
      ),
      const Onboarding(
        title: "Easy Fund Transfer",
        subTitle:
            "Reference site about Lorem Ipsum, giving information origins as well as a random",
      ),
    ]);
  }
}
