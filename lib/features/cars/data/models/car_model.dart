import 'dart:math';

class CarModel({
  required final int carID,
  required final String name,
  required final int odo,
  required final bool avatar,
  required final int servicesTotal,
  required final List<CarExtraDataModel> carExtraDataModel,
  final bool publicEnabled = false,
  final String? publicToken,
}) implements Comparable<CarModel> {
  static const _maxExtDataLength = 5;

  CarModel copyWith({required int newOdo}) => CarModel(
    carID: carID,
    name: name,
    odo: newOdo,
    avatar: avatar,
    servicesTotal: servicesTotal,
    carExtraDataModel: carExtraDataModel,
    publicEnabled: publicEnabled,
    publicToken: publicToken,
  );

  factory CarModel.fromJson(Map<String, dynamic> json) => CarModel(
    carID: json['car_id'] as int,
    name: json['name'] as String,
    odo: json['odo'] as int,
    avatar: json['avatar'] as bool,
    servicesTotal: json['services_total'] as int? ?? 0,
    publicEnabled: json['public_enabled'] as bool? ?? false,
    publicToken: json['public_token'] as String?,
    carExtraDataModel:
        json['car_ext_data'] == null
              ? []
              : _cutCarExtDataList(
                  (json['car_ext_data'] as List<dynamic>)
                      .cast<Map<String, dynamic>>(),
                ).map((e) => CarExtraDataModel.fromJson(e)).toList()
          ..sort(),
  );

  static List<Map<String, dynamic>> _cutCarExtDataList(
    List<Map<String, dynamic>> list,
  ) {
    return list.sublist(0, [list.length, _maxExtDataLength].reduce(min));
  }

  @override
  int compareTo(CarModel other) => carID - other.carID;
}

class const CarExtraDataModel({
  required final int odo,
  required final int leftOdo,
  required final String groupName,
}) implements Comparable<CarExtraDataModel> {
  factory CarExtraDataModel.fromJson(Map<String, dynamic> json) =>
      CarExtraDataModel(
        odo: json['service_odo'] as int,
        leftOdo: json['left_odo'] as int,
        groupName: json['group_name'] as String,
      );

  @override
  int compareTo(CarExtraDataModel other) =>
      (odo + leftOdo) - (other.odo + other.leftOdo);
}
