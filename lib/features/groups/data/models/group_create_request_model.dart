import 'package:odo24_mobile/core/http/models/json_serializable_interface.dart';

class GroupCreateRequestModel({required final String name}) implements JsonSerializable {
  @override
  Map<String, Object?> toJson() => {'name': name};
}
