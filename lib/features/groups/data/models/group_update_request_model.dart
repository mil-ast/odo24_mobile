import 'package:odo24_mobile/core/http/models/json_serializable_interface.dart';

class GroupUpdateRequestModel({required final int groupID, required final String name}) implements JsonSerializable {
  @override
  Map<String, Object?> toJson() => {'name': name};
}
