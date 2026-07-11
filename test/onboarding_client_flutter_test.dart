import "package:flutter_test/flutter_test.dart";
import "package:onboarding_client_flutter/onboarding_client_flutter.dart";

void main() {
  test("package exports the onboarding model", () {
    const onboarding = Onboarding(title: "Title", subTitle: "Subtitle");

    expect(onboarding.title, "Title");
    expect(onboarding.subTitle, "Subtitle");
  });
}
