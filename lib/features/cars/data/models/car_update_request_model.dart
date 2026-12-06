import 'package:odo24_mobile/core/http/models/json_serializable_interface.dart';

class const CarUpdateRequestModel({
  required final int carID,
  required final String name,
  required final int odo,
  final bool avatar = false,
}) implements JsonSerializable {
  @override
  Map<String, Object?> toJson() => {'name': name, 'odo': odo, 'avatar': avatar};
}
