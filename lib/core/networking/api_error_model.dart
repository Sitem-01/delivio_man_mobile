import 'package:json_annotation/json_annotation.dart';

part 'api_error_model.g.dart';

@JsonSerializable()
class ApiErrorModel {
  final bool? status;
  final dynamic error;
  final Meta? meta;

  ApiErrorModel({
    this.status,
    this.error,
    this.meta,
  });

  factory ApiErrorModel.fromJson(Map<String, dynamic> json) =>
      _$ApiErrorModelFromJson(json);

  Map<String, dynamic> toJson() => _$ApiErrorModelToJson(this);

 
 String getAllErrorMessages() {
  if (error == null) {
    return meta?.message ?? "Unknownbbb error";
  }

  if (error is String) {
    return error;
  }

  if (error is Map<String, dynamic>) {
    return (error as Map<String, dynamic>)
        .entries
        .map((e) {
          final value = e.value;
          if (value is List) {
            return value.join(', ');
          } else {
            return value.toString();
          }
        })
        .join('\n');
  }

  return meta?.message ?? "Unknownnnnn,, error";
}

}

@JsonSerializable()
class Meta {
  final String? message;
  final int? code;

  Meta({this.message, this.code});

  factory Meta.fromJson(Map<String, dynamic> json) => _$MetaFromJson(json);

  Map<String, dynamic> toJson() => _$MetaToJson(this);
}
