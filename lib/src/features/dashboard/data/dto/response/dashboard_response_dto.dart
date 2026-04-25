import 'package:json_annotation/json_annotation.dart';

import '../../../domain/models/task.dart';

part 'dashboard_response_dto.g.dart';

@JsonSerializable()
class DashboardResponseDto {
  const DashboardResponseDto({
    required this.messages,
    required this.data,
    required this.status,
  });

  factory DashboardResponseDto.fromJson(Map<String, dynamic> json) =>
      _$DashboardResponseDtoFromJson(json);

  @JsonKey(name: 'MESSAGES')
  final Messages messages;

  @JsonKey(name: 'DATA')
  final Data data;

  @JsonKey(name: 'STATUS')
  final String status;
}

@JsonSerializable()
class MoIndicatorsResponse {
  const MoIndicatorsResponse({
    required this.messages,
    required this.data,
    required this.status,
  });

  factory MoIndicatorsResponse.fromJson(Map<String, dynamic> json) =>
      _$MoIndicatorsResponseFromJson(json);

  @JsonKey(name: 'MESSAGES')
  final Messages messages;

  @JsonKey(name: 'DATA')
  final Data data;

  @JsonKey(name: 'STATUS')
  final String status;
}

@JsonSerializable()
class Messages {
  const Messages({
    this.error,
    this.warning,
    this.info,
  });

  factory Messages.fromJson(Map<String, dynamic> json) =>
      _$MessagesFromJson(json);

  @JsonKey(name: 'error')
  final dynamic error;

  @JsonKey(name: 'warning')
  final dynamic warning;

  @JsonKey(name: 'info')
  final dynamic info;
}

@JsonSerializable()
class Data {
  const Data({
    required this.page,
    required this.pagesCount,
    required this.rowsCount,
    required this.rowsTotalCount,
    required this.rows,
  });

  factory Data.fromJson(Map<String, dynamic> json) =>
      _$DataFromJson(json);

  @JsonKey(name: 'page')
  final int page;

  @JsonKey(name: 'pages_count')
  final int pagesCount;

  @JsonKey(name: 'rows_count')
  final int rowsCount;

  @JsonKey(name: 'rows_total_count')
  final int rowsTotalCount;

  @JsonKey(name: 'rows')
  final List<TaskDto> rows;
}

@JsonSerializable()
class TaskDto {
  const TaskDto({
    required this.name,
    required this.indicatorToMoId,
    required this.parentId,
    required this.order,
  });

  factory TaskDto.fromJson(Map<String, dynamic> json) =>
      _$TaskDtoFromJson(json);

  @JsonKey(name: 'name')
  final String name;

  @JsonKey(name: 'indicator_to_mo_id')
  final int indicatorToMoId;

  @JsonKey(name: 'parent_id')
  final int parentId;

  @JsonKey(name: 'order')
  final int order;

  Task toDomain() {
    return Task(
      name: name,
      indicatorToMoId: indicatorToMoId,
      parentId: parentId,
      order: order,
    );
  }
}

