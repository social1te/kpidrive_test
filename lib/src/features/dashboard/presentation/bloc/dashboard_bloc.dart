import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:kpidrive_test/src/features/dashboard/domain/usecases/dashboard_usecase.dart';
import 'package:kpidrive_test/src/features/dashboard/domain/usecases/save_task_usecase.dart';

import '../../domain/models/task.dart';

part 'dashboard_event.dart';

part 'dashboard_state.dart';

part 'dashboard_bloc.freezed.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final GetTasksUseCase _getTasks;
  final SaveTaskPositionUseCase _saveTaskPosition;

  DashboardBloc({
    required GetTasksUseCase getTasks,
    required SaveTaskPositionUseCase saveTaskPosition,
  }) : _getTasks = getTasks,
       _saveTaskPosition = saveTaskPosition,
       super(const DashboardState.initial()) {
    on<_LoadTasks>(_onLoadTasks);
    on<_MoveTask>(_onMoveTask);
  }

  Future<void> _onLoadTasks(
    _LoadTasks event,
    Emitter<DashboardState> emit,
  ) async {
    emit(const DashboardState.loading());
    try {
      final tasks = await _getTasks();
      emit(DashboardState.loaded(tasks: tasks));
    } catch (e) {
      emit(DashboardState.error(message: e.toString()));
    }
  }

  Future<void> _onMoveTask(
    _MoveTask event,
    Emitter<DashboardState> emit,
  ) async {
    if (state is _Loaded) {
      final currentTasks = (state as _Loaded).tasks;
      final taskIndex = currentTasks.indexWhere(
        (t) => t.indicatorToMoId == event.taskId,
      );

      if (taskIndex != -1) {
        final oldTask = currentTasks[taskIndex];

        final updatedTask = Task(
          name: oldTask.name,
          indicatorToMoId: oldTask.indicatorToMoId,
          parentId: event.newFolderId,
          order: event.newOrder,
        );
        final newTasks = List<Task>.from(currentTasks);
        newTasks[taskIndex] = updatedTask;

        emit(DashboardState.loaded(tasks: newTasks));
      }
    }

    try {
      await _saveTaskPosition(
        taskId: event.taskId,
        folderId: event.newFolderId,
        order: event.newOrder,
      );
    } catch (e) {
      emit(DashboardState.error(message: 'Не удалось сохранить: $e'));
    }
  }
}
