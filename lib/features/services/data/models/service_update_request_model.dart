import 'package:odo24_mobile/core/http/models/json_serializable_interface.dart';

class const ServiceUpdateRequestModel({
  final int? odo,
  final int? nextDistance,
  required final String dt,
  final String? description,
  final int? price,
}) implements JsonSerializable {
  @override
  Map<String, Object?> toJson() => {
    'odo': odo,
    'next_distance': nextDistance,
    'dt': dt,
    'description': description,
    'price': price,
  };
}
