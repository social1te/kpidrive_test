// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_task_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SaveTaskResponseDto _$SaveTaskResponseDtoFromJson(Map<String, dynamic> json) =>
    SaveTaskResponseDto(
      messages: Messages.fromJson(json['MESSAGES'] as Map<String, dynamic>),
      status: json['STATUS'] as String,
      data: json['DATA'],
    );

Map<String, dynamic> _$SaveTaskResponseDtoToJson(
  SaveTaskResponseDto instance,
) => <String, dynamic>{
  'MESSAGES': instance.messages,
  'DATA': instance.data,
  'STATUS': instance.status,
};
