// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _i687;

import 'package:injectable/injectable.dart' as _i526;
import 'package:onboarding_client_flutter/src/data/hardcoded_onboarding_repository.dart'
    as _i1047;
import 'package:onboarding_client_flutter/src/domain/repository/onboarding_repository.dart'
    as _i567;
import 'package:onboarding_client_flutter/src/domain/repository/use_case/onboarding_use_case.dart'
    as _i602;

class OnboardingClientFlutterPackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    gh.factory<_i567.OnboardingRepository>(
        () => _i1047.HardcodedOnboardingRepository());
    gh.factory<_i602.OnboardingUseCase>(
        () => _i602.DefaultOnboardingUseCase(gh<_i567.OnboardingRepository>()));
  }
}
