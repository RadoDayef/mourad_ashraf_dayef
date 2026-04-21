import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mourad_ashraf_dayef/core/network/response_result.dart';
import 'package:mourad_ashraf_dayef/features/home/data/home_repo.dart';
import 'package:mourad_ashraf_dayef/features/home/data/models/profile_model.dart';

part 'home_cubit.freezed.dart';
part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeRepo _repo;

  HomeCubit(this._repo) : super(HomeState.loading()) {
    getHomeData();
  }

  void getHomeData() async {
    final ResponseResult<ProfileModel> response = await _repo.getProfile();
    response.when(success: (profile) => Future.delayed(2.5.sec, () => emit(HomeState.success(profile))), failure: (exception) => Future.delayed(2.5.sec, () => emit(HomeState.failure(exception))));
  }
}
