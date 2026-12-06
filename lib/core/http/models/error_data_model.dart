class const ErrorDataModel(final String key, final String message) {
  factory ErrorDataModel.fromJson(Map<String, dynamic> json) =>
      ErrorDataModel(json['key'] as String, json['message'] as String);
}
