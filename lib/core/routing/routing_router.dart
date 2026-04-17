import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_navkit/flutter_navkit.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:mourad_ashraf_dayef/core/dependency_injection/dependency_injection.dart';
import 'package:mourad_ashraf_dayef/core/routing/routing_names.dart';
import 'package:mourad_ashraf_dayef/features/about/logic/about_cubit/about_cubit.dart';
import 'package:mourad_ashraf_dayef/features/about/ui/about_screen.dart';
import 'package:mourad_ashraf_dayef/features/failure/ui/failure_screen.dart';
import 'package:mourad_ashraf_dayef/features/home/logic/home_cubit/home_cubit.dart';
import 'package:mourad_ashraf_dayef/features/home/ui/home_screen.dart';

class RoutingRouter {
  RoutingRouter._();

  static List<NavKitGeneratedRoute> generatedRoutes = [
    generatedFailureRoute,
    NavKitGeneratedRoute(
      duration: 500.milSec,
      name: RoutingNames.home.route,
      transitionType: NavKitGeneratedRouteTransitionType.fade,
      builder: (_) => BlocProvider(create: (context) => DependencyInjection.getIt<HomeCubit>(), child: HomeScreen()),
    ),
    NavKitGeneratedRoute(
      duration: 500.milSec,
      name: RoutingNames.about.route,
      transitionType: NavKitGeneratedRouteTransitionType.fade,
      builder: (_) => BlocProvider(create: (context) => DependencyInjection.getIt<AboutCubit>(), child: AboutScreen()),
    ),
  ];

  static NavKitGeneratedRoute generatedFailureRoute = NavKitGeneratedRoute(
    duration: 500.milSec,
    builder: (_) => FailureScreen(),
    name: RoutingNames.failure.route,
    transitionType: NavKitGeneratedRouteTransitionType.fade,
  );
}
