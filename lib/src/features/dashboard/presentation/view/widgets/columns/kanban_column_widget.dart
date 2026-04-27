import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kpidrive_test/src/common/extensions/context_extensions.dart';
import 'package:kpidrive_test/src/config/styles/extensions/theme_colors.dart';
import 'package:kpidrive_test/src/config/styles/extensions/theme_typography.dart';
import 'package:kpidrive_test/src/features/dashboard/presentation/models/column_data.dart';
import 'package:kpidrive_test/src/features/dashboard/domain/models/task.dart';
import 'package:kpidrive_test/src/features/dashboard/presentation/models/task_drag_data.dart';
import 'package:kpidrive_test/src/features/dashboard/presentation/bloc/dashboard_bloc.dart';
import 'package:kpidrive_test/src/features/dashboard/presentation/view/widgets/columns/empty_column_widget.dart';
import 'package:kpidrive_test/src/features/dashboard/presentation/view/widgets/columns/task_list_widget.dart';

class KanbanColumn extends StatefulWidget {
  final ColumnData column;
  final double width;

  const KanbanColumn({
    super.key,
    required this.column,
    required this.width,
  });

  @override
  State<KanbanColumn> createState() => _KanbanColumnState();
}

class _KanbanColumnState extends State<KanbanColumn> {
  bool _isTargeted = false;

  @override
  Widget build(BuildContext context) {
    final theme = context.colorExt;
    final text = context.textExt;
    final tasks = widget.column.tasks;

    return SizedBox(
      width: widget.width,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: theme.secondaryBackgroundColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: _isTargeted
                ? theme.accentColor.withOpacity(0.5)
                : Colors.white.withOpacity(0.06),
            width: _isTargeted ? 1.5 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildHeader(theme, text, tasks.length),
            Expanded(
              child: _buildDropZone(tasks, widget.column.folderId),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(ThemeColors theme, ThemeTypography text, int taskCount) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        gradient: theme.mainGradient,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(11)),
      ),
      child: Row(
        children: [
          const Icon(Icons.folder_open_rounded, color: Colors.white, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              widget.column.name,
              style: text.interHeavy17.copyWith(color: Colors.white),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          _buildCounterBadge(text, taskCount),
        ],
      ),
    );
  }

  Widget _buildCounterBadge(ThemeTypography text, int count) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        '$count',
        style: text.interSemibold15.copyWith(color: Colors.white),
      ),
    );
  }

  Widget _buildDropZone(List<Task> tasks, int folderId) {
    return DragTarget<TaskDragData>(
      onWillAcceptWithDetails: (_) {
        if (!_isTargeted) setState(() => _isTargeted = true);
        return true;
      },
      onLeave: (_) {
        if (_isTargeted) setState(() => _isTargeted = false);
      },
      onAcceptWithDetails: (details) {
        setState(() => _isTargeted = false);
        _handleDrop(details.data);
      },
      builder: (_, _, _) {
        final hasItems = tasks.isNotEmpty;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(8),
          color: _isTargeted
              ? context.colorExt.accentColor.withOpacity(0.08)
              : Colors.transparent,
          child: hasItems
              ? TaskListWidget(tasks: tasks, folderId: folderId)
              : const EmptyColumnWidget(),
        );
      },
    );
  }

  void _handleDrop(TaskDragData data) {
    context.read<DashboardBloc>().add(
      DashboardEvent.moveTask(
        taskId: data.task.indicatorToMoId,
        newFolderId: widget.column.folderId,
        newOrder: widget.column.tasks.length,
      ),
    );
  }
}