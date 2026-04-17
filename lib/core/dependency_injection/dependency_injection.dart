import 'package:get_it/get_it.dart';
import 'package:mourad_ashraf_dayef/features/about/data/about_repo.dart';
import 'package:mourad_ashraf_dayef/features/about/logic/about_cubit/about_cubit.dart';
import 'package:mourad_ashraf_dayef/features/home/data/home_repo.dart';
import 'package:mourad_ashraf_dayef/features/home/logic/home_cubit/home_cubit.dart';

class DependencyInjection {
  DependencyInjection._();

  static final GetIt getIt = GetIt.instance;

  static Future<void> init() async {
    /// Repos
    getIt.registerLazySingleton<HomeRepo>(() => HomeRepo());
    getIt.registerLazySingleton<AboutRepo>(() => AboutRepo());

    /// Cubits
    getIt.registerFactory(() => HomeCubit(getIt<HomeRepo>()));
    getIt.registerFactory(() => AboutCubit(getIt<AboutRepo>()));
  }
}
