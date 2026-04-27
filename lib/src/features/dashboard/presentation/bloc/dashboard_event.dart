part of 'dashboard_bloc.dart';

@freezed
class DashboardEvent with _$DashboardEvent {
  const factory DashboardEvent.started() = _Started;
  const factory DashboardEvent.loadTasks() = _LoadTasks;

  const factory DashboardEvent.moveTask({
    required int taskId,
    required int newFolderId,
    required int newOrder,
  }) = _MoveTask;
}
