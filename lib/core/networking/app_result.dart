import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tharwat_fruits_hub/core/networking/errors/error.dart';

part 'app_result.freezed.dart';

@freezed
abstract class AppResult<T> with _$AppResult {
  const factory AppResult.success(T data) = Success<T>;
  const factory AppResult.failure(ServerError error) = Failure<T>;
}
//dart run build_runner build
