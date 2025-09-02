import 'package:go_router/go_router.dart';
import 'package:go_router_test/enums.dart';
import 'package:go_router_test/home.dart';
import 'package:go_router_test/logger.dart';
import 'package:go_router_test/profile.dart';
import 'package:go_router_test/profile_item.dart';

class GoRouterConfig {
  static GoRouter router() {
    return GoRouter(
      initialLocation: '/${AppRoutes.home.path}',
      routes: [
        GoRoute(
          name: AppRoutes.home.name,
          path: "/${AppRoutes.home.path}",
          builder: (context, state) {
            return const Home();
          },
          routes: [
            GoRoute(
              name: AppRoutes.profile.name,
              path: AppRoutes.profile.path,
              builder: (context, state) {
                return ProfilePage(name: state.extra as String);
              },
            ),

            GoRoute(
              name: AppRoutes.profileWithParam.name,
              path: "${AppRoutes.profileWithParam.path}/:name",
              builder: (context, state) {
                return ProfilePage(name: state.pathParameters['name']!);
              },
            ),

            GoRoute(
              name: AppRoutes.profileItem.name,
              path: AppRoutes.profileItem.path,
              builder: (context, state) {
                return ProfileItem(name: state.extra as String);
              },
            ),
          ],
        ),
      ],
      redirect: (context, state) {
        log.t("Matched location: ${state.matchedLocation}");
        return null;
      },
    );
  }
}
