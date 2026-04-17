part of 'about_cubit.dart';

@freezed
class AboutState with _$AboutState {
  const factory AboutState.loading() = _Loading;

  const factory AboutState.success() = _Success;

  const factory AboutState.failure() = _Failure;
}
