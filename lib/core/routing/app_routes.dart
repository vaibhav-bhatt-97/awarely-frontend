
sealed class AppRoute {
  const AppRoute();
}

class LoginRoute extends AppRoute {
  const LoginRoute();
}

class HomeRoute extends AppRoute {
  const HomeRoute();
}
class ReferralOnboardingRoute extends AppRoute {
  final referrerUid;
  final campaign;
  ReferralOnboardingRoute({required this.referrerUid, required this.campaign});
}