import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tharwat_fruits_hub/feature/auth/data/models/user_model.dart';

part 'login_state.freezed.dart';

@freezed
class LoginState with _$LoginState {
  const factory LoginState.initial() = _Initial;

  const factory LoginState.loading() = Loading;
  const factory LoginState.success(UserModel userMode) = Success;
  const factory LoginState.failure(String message) = Failure;
}
