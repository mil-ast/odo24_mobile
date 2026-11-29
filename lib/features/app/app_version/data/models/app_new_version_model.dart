class AppNewVersionModel {
  final String versionName;
  final int versionCode;

  const new({required this.versionName, required this.versionCode});

  factory AppNewVersionModel.fromJson(Map<String, Object?> json) {
    if (json case {'version_code': int versionCode, 'version_name': String versionName}) {
      return AppNewVersionModel(versionCode: versionCode, versionName: versionName);
    }

    throw FormatException('Неверный формат JSON для AppNewVersionModel: $json');
  }
}

class AppVersionInfoModel {
  final String currentVersionName;
  final int currentVersionCode;
  final String? storageVersionName;
  final int? storageVersionCode;

  const new({
    required this.currentVersionName,
    required this.currentVersionCode,
    this.storageVersionName,
    this.storageVersionCode,
  });

  bool get hasNewVersion => storageVersionCode != null && storageVersionCode! > currentVersionCode;
}
