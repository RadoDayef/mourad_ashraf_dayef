import 'package:flutter_bloc/flutter_bloc.dart';

class HomeAnimationCubit extends Cubit<List<bool>> {
  HomeAnimationCubit() : super([false, false]) {
    Future.microtask(() => startAnimation());
  }

  void startAnimation() => emit([true, false]);

  void reverseAnimation() => emit([false, true]);
}
