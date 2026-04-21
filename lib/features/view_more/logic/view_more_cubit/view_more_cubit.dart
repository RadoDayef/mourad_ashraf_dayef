import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mourad_ashraf_dayef/features/view_more/data/view_more_repo.dart';

part 'view_more_cubit.freezed.dart';
part 'view_more_state.dart';

class ViewMoreCubit extends Cubit<ViewMoreState> {
  final ViewMoreRepo _repo;

  ViewMoreCubit(this._repo) : super(ViewMoreState.loading());
}
