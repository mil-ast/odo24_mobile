class ServiceModel({
  required final int serviceID,
  required final int? odo,
  required final int? nextDistance,
  required final DateTime dt,
  required final String? description,
  required final int? price,
}) implements Comparable<ServiceModel> {
  // осталось до следующей замены
  int? leftDistance;

  ServiceModel copyWith({required DateTime dt, int? odo, int? price, int? nextDistance, String? description}) =>
      ServiceModel(
        serviceID: serviceID,
        odo: odo,
        dt: dt,
        price: price,
        nextDistance: nextDistance,
        description: description,
      );

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    return ServiceModel(
      serviceID: json['service_id'] as int,
      odo: json['odo'] as int?,
      nextDistance: json['next_distance'] as int?,
      dt: DateTime.parse(json['dt'] as String),
      description: json['description'] as String?,
      price: json['price'] as int?,
    );
  }

  @override
  int compareTo(ServiceModel other) {
    if (odo != null && other.odo != null) {
      return other.odo! - odo!;
    }
    return 0;
  }
}
