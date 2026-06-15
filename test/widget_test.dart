import 'package:flutter_test/flutter_test.dart';
import 'package:safarai/app/routes/app_pages.dart';

void main() {
  test('Safar AI exposes the required route table', () {
    final routeNames = AppPages.pages.map((page) => page.name).toSet();

    expect(routeNames, contains(AppRoutes.splash));
    expect(routeNames, contains(AppRoutes.onboarding));
    expect(routeNames, contains(AppRoutes.login));
    expect(routeNames, contains(AppRoutes.home));
    expect(routeNames, contains(AppRoutes.translator));
    expect(routeNames, contains(AppRoutes.emergency));
    expect(routeNames, contains(AppRoutes.countryGuide));
    expect(routeNames, contains(AppRoutes.phrases));
    expect(routeNames, contains(AppRoutes.pronunciation));
    expect(routeNames, contains(AppRoutes.scamAlert));
    expect(routeNames, contains(AppRoutes.chat));
    expect(routeNames, contains(AppRoutes.profile));
    expect(routeNames, contains(AppRoutes.settings));
  });
}
