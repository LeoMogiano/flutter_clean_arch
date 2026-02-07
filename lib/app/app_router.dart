import 'package:go_router/go_router.dart';
import 'package:my_app/modules/base/base_routes.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: BaseRoutes.home,
  routes: [
    // GoRoute(
    //   path: '/',
    //   builder: (context, state) => const HomeScreen(),
    // ),

    ...BaseRoutes.routes,
    // ...ProfileRoutes.routes,
    // ...PaymentsRoutes.routes,
  ],
);
