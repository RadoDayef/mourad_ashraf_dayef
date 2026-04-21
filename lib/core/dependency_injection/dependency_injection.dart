import 'package:get_it/get_it.dart';
import 'package:mourad_ashraf_dayef/features/home/data/home_repo.dart';
import 'package:mourad_ashraf_dayef/features/home/logic/home_animation_cubit/home_animation_cubit.dart';
import 'package:mourad_ashraf_dayef/features/home/logic/home_cubit/home_cubit.dart';
import 'package:mourad_ashraf_dayef/features/view_more/data/view_more_repo.dart';
import 'package:mourad_ashraf_dayef/features/view_more/logic/view_more_cubit/view_more_cubit.dart';

class DependencyInjection {
  DependencyInjection._();

  static final GetIt getIt = GetIt.instance;

  static Future<void> init() async {
    /// Repos
    getIt.registerLazySingleton<HomeRepo>(() => HomeRepo());
    getIt.registerLazySingleton<ViewMoreRepo>(() => ViewMoreRepo());

    /// Cubits
    getIt.registerFactory(() => HomeAnimationCubit());
    getIt.registerFactory(() => HomeCubit(getIt<HomeRepo>()));
    getIt.registerFactory(() => ViewMoreCubit(getIt<ViewMoreRepo>()));
  }
}
