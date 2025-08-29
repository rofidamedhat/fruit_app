import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tharwat_fruits_hub/feature/auth/data/models/user_model.dart';

part 'sign_up_state.freezed.dart';

@freezed
class SignUpState with _$SignUpState {
  const factory SignUpState.initial() = _Initial;

  const factory SignUpState.loading() = Loading;
  const factory SignUpState.success(UserModel userMode) = Success;
  const factory SignUpState.failure(String message) = Failure;
}
