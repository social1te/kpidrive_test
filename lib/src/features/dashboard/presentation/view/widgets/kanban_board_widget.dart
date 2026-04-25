import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kpidrive_test/src/common/extensions/context_extensions.dart';
import 'package:kpidrive_test/src/config/styles/colors.dart';
import 'package:kpidrive_test/src/features/dashboard/domain/models/task.dart';
import 'package:kpidrive_test/src/features/dashboard/presentation/bloc/dashboard_bloc.dart';

class TaskDragData {
  final Task task;
  final int sourceFolderId;

  TaskDragData(this.task, this.sourceFolderId);
}

class KanbanBoardWidget extends StatelessWidget {
  final List<Task> tasks;

  const KanbanBoardWidget({super.key, required this.tasks});

  @override
  Widget build(BuildContext context) {
    final columns = _groupTasksByFolder(tasks);

    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: columns.length,
        itemBuilder: (context, index) =>
            _KanbanColumn(column: columns[index], allColumns: columns),
      ),
    );
  }

  List<_ColumnData> _groupTasksByFolder(List<Task> tasks) {
    final folderMap = <int, List<Task>>{};
    for (final task in tasks) {
      folderMap.putIfAbsent(task.parentId, () => []).add(task);
    }
    for (final entry in folderMap.entries) {
      entry.value.sort((a, b) => a.order.compareTo(b.order));
    }
    return folderMap.entries.map((entry) {
      return _ColumnData(
        folderId: entry.key,
        name: _getFolderName(entry.key),
        tasks: entry.value,
      );
    }).toList()..sort((a, b) => a.folderId.compareTo(b.folderId));
  }

  String _getFolderName(int id) {
    switch (id) {
      case 4256: return 'Входящие';
      case 317719: return 'Завершено';
      case 318201: return 'В работе';
      case 318020: return 'Разработка';
      case 318131: return 'Планирование';
      case 317898: return 'Операционные задачи';
      case 317963: return 'Личные вопросы';
      case 318198: return 'ТЗ и Документация';
      case 318133: return 'Сайт и Интеграции';
      case 318155: return 'Обучение и Найм';
      case 318192: return 'Клиенты и Продажи';
      case 318139: return 'Процессы и Развитие';
      case 318019: return 'Технические задачи';
      case 318200: return 'Бухгалтерия';
      default: return '#$id';
    }
  }
}

class _ColumnData {
  final int folderId;
  final String name;
  final List<Task> tasks;

  _ColumnData({
    required this.folderId,
    required this.name,
    required this.tasks,
  });
}

class _KanbanColumn extends StatefulWidget {
  final _ColumnData column;
  final List<_ColumnData> allColumns;

  const _KanbanColumn({required this.column, required this.allColumns});

  @override
  State<_KanbanColumn> createState() => _KanbanColumnState();
}

class _KanbanColumnState extends State<_KanbanColumn> {
  bool _isTargeted = false;

  @override
  Widget build(BuildContext context) {
    final headerWidget = Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.ateneoBlue,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
      ),
      child: Row(
        children: [
          const Icon(Icons.drag_indicator_rounded, size: 24, color: Colors.white),
          const SizedBox(width: 8),
          Text(
            widget.column.name,
            style: context.textExt.interRegular20.copyWith(color: Colors.white),
          ),
        ],
      ),
    );

    return Container(
      width: 300,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        color: context.colorExt.primaryBackgroundColor,
        borderRadius: BorderRadius.circular(4),
        border: _isTargeted ? Border.all(color: Colors.white, width: 1) : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          headerWidget,
          Expanded(
            child: DragTarget<TaskDragData>(
              onWillAcceptWithDetails: (details) {
                setState(() => _isTargeted = true);
                return true;
              },
              onLeave: (data) => setState(() => _isTargeted = false),
              onAcceptWithDetails: (details) {
                setState(() => _isTargeted = false);
                _handleDrop(details.data);
              },
              builder: (context, candidateData, rejectedData) {
                return Container(
                  color: Colors.transparent,
                  child: ListView.builder(
                    padding: const EdgeInsets.all(8),
                    itemCount: widget.column.tasks.length,
                    itemBuilder: (context, index) {
                      final task = widget.column.tasks[index];
                      return _TaskCard(
                        task: task,
                        sourceFolderId: widget.column.folderId,
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _handleDrop(TaskDragData data) {
    final bloc = context.read<DashboardBloc>();
    final newOrder = widget.column.tasks.length;
    bloc.add(
      DashboardEvent.moveTask(
        taskId: data.task.indicatorToMoId,
        newFolderId: widget.column.folderId,
        newOrder: newOrder,
      ),
    );
  }
}

class _TaskCard extends StatelessWidget {
  final Task task;
  final int sourceFolderId;

  const _TaskCard({required this.task, required this.sourceFolderId});

  @override
  Widget build(BuildContext context) {
    final cardContent = Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: context.colorExt.secondaryBackgroundColor,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        task.name,
        style: context.textExt.interRegular15.copyWith(color: Colors.white),
      ),
    );

    return Draggable<TaskDragData>(
      data: TaskDragData(task, sourceFolderId),
      feedback: Material(
        color: Colors.transparent,
        elevation: 0,
        borderRadius: BorderRadius.circular(4),
        child: cardContent,
      ),
      childWhenDragging: const SizedBox.shrink(),
      child: cardContent,
    );
  }
}