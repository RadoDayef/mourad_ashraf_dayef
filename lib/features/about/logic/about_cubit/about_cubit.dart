import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mourad_ashraf_dayef/features/about/data/about_repo.dart';

part 'about_cubit.freezed.dart';
part 'about_state.dart';

class AboutCubit extends Cubit<AboutState> {
  final AboutRepo _repo;

  AboutCubit(this._repo) : super(AboutState.loading());
}
