import "package:flutter_test/flutter_test.dart";
import "package:onboarding_client_flutter/src/di/injector.dart";

void main() {
  test("initOnboardingClientPackage initializes without throwing", () {
    expect(initOnboardingClientPackage, returnsNormally);
  });
}
