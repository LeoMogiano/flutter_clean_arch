import 'package:go_router/go_router.dart';
import 'package:my_app/modules/base/presentation/screens/home_screen.dart';

class BaseRoutes {
  static const home = '/home';

  static List<RouteBase> get routes => [
    GoRoute(
      path: home,
      name: 'home',
      builder: (_, _) => const HomeScreen(),
    ),
  ];
}
