class const CarPublicStateModel({
  required final bool publicEnabled,
  final String? publicToken,
}) {
  factory CarPublicStateModel.fromJson(Map<String, dynamic> json) =>
      CarPublicStateModel(
        publicEnabled: json['public_enabled'] as bool? ?? false,
        publicToken: json['public_token'] as String?,
      );
}
