part of 'view_more_cubit.dart';

@freezed
class ViewMoreState with _$ViewMoreState {
  const factory ViewMoreState.loading() = _Loading;

  const factory ViewMoreState.success() = _Success;

  const factory ViewMoreState.failure() = _Failure;
}
