import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:the_dynmic_state_shard/models/task.dart';

part 'app_state.freezed.dart';
@freezed
abstract class AppState with _$AppState {
  const factory AppState({
    @Default([]) List<Task> tasks,
  }) = _AppState;
}
