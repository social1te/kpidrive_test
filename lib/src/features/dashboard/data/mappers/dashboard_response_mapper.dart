import 'package:kpidrive_test/src/features/dashboard/data/dto/response/dashboard_response_dto.dart';

class Task {
  const Task({
    required this.name,
    required this.indicatorToMoId,
    required this.parentId,
    required this.order,
  });

  final String name;
  final int indicatorToMoId;
  final int parentId;
  final int order;
}

class DashboardData {
  const DashboardData({
    required this.page,
    required this.pagesCount,
    required this.rowsCount,
    required this.rowsTotalCount,
    required this.rows,
  });

  final int page;
  final int pagesCount;
  final int rowsCount;
  final int rowsTotalCount;
  final List<Task> rows;
}

class Messages {
  const Messages({
    this.error,
    this.warning,
    this.info,
  });

  final dynamic error;
  final dynamic warning;
  final dynamic info;
}

class DashboardResponse {
  const DashboardResponse({
    required this.messages,
    required this.data,
    required this.status,
  });

  final Messages messages;
  final DashboardData data;
  final String status;

  List<Task> get tasks => data.rows;
}

class DashboardMapper {
  DashboardResponse mapToDomain(DashboardResponseDto dto) {
    return DashboardResponse(
      messages: Messages(
        error: dto.messages.error,
        warning: dto.messages.warning,
        info: dto.messages.info,
      ),
      data: DashboardData(
        page: dto.data.page,
        pagesCount: dto.data.pagesCount,
        rowsCount: dto.data.rowsCount,
        rowsTotalCount: dto.data.rowsTotalCount,
        rows: dto.data.rows.map((taskDto) => Task(
          name: taskDto.name,
          indicatorToMoId: taskDto.indicatorToMoId,
          parentId: taskDto.parentId,
          order: taskDto.order,
        )).toList(),
      ),
      status: dto.status,
    );
  }
}