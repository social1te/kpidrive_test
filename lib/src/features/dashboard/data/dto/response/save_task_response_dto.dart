import 'package:json_annotation/json_annotation.dart';
import 'dashboard_response_dto.dart';

part 'save_task_response_dto.g.dart';

@JsonSerializable()
class SaveTaskResponseDto {
  const SaveTaskResponseDto({
    required this.messages,
    required this.status,
    this.data,
  });

  factory SaveTaskResponseDto.fromJson(Map<String, dynamic> json) =>
      _$SaveTaskResponseDtoFromJson(json);

  @JsonKey(name: 'MESSAGES')
  final Messages messages;

  @JsonKey(name: 'DATA')
  final dynamic data;

  @JsonKey(name: 'STATUS')
  final String status;
}