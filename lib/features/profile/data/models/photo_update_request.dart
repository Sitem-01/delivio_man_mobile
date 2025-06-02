import 'dart:io';

import 'package:json_annotation/json_annotation.dart';

part 'photo_update_request.g.dart';

@JsonSerializable()
class PhotoUpdateRequest {
  @JsonKey(ignore: true)
  final File ? profile;

  PhotoUpdateRequest({
     this.profile,
  });

 

  Map<String, dynamic> toJson() => _$PhotoUpdateRequestToJson(this);
}