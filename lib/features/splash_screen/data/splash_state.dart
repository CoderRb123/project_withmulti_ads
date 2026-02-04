



import 'package:freezed_annotation/freezed_annotation.dart';

part 'splash_state.freezed.dart';

@Freezed()
abstract class SplashState with _$SplashState {
  const factory SplashState({
    @Default(false) bool isLoading,
    @Default("") String errorMessage,
}) = _SplashState;
}