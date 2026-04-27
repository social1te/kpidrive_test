import 'package:flutter/material.dart';
import 'package:kpidrive_test/src/common/utils/folder_name_resolver.dart';
import 'package:kpidrive_test/src/features/dashboard/presentation/models/column_data.dart';
import 'package:kpidrive_test/src/features/dashboard/domain/models/task.dart';
import 'package:kpidrive_test/src/features/dashboard/presentation/view/widgets/columns/kanban_column_widget.dart';

class KanbanBoardWidget extends StatelessWidget {
  final List<Task> tasks;

  const KanbanBoardWidget({super.key, required this.tasks});

  @override
  Widget build(BuildContext context) {
    final columns = _groupTasksByFolder(tasks);
    return LayoutBuilder(
      builder: (context, constraints) {
        final colWidth = constraints.maxWidth < 600 ? 260.0 : 300.0;
        return ScrollConfiguration(
          behavior: ScrollConfiguration.of(context).copyWith(scrollbars: false),
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            itemCount: columns.length,
            separatorBuilder: (_, __) => const SizedBox(width: 16),
            itemBuilder: (context, index) => KanbanColumn(
              column: columns[index],
              width: colWidth,
            ),
          ),
        );
      },
    );
  }

  List<ColumnData> _groupTasksByFolder(List<Task> tasks) {
    final folderMap = <int, List<Task>>{};
    for (final task in tasks) {
      folderMap.putIfAbsent(task.parentId, () => []).add(task);
    }
    for (final entry in folderMap.entries) {
      entry.value.sort((a, b) => a.order.compareTo(b.order));
    }
    return folderMap.entries
        .map(
          (e) => ColumnData(
        folderId: e.key,
        name: FolderNameResolver.resolve(e.key),
        tasks: e.value,
      ),
    )
        .toList()
      ..sort((a, b) => a.folderId.compareTo(b.folderId));
  }
}