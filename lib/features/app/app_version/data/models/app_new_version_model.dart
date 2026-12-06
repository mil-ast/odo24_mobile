class const AppNewVersionModel({required final String versionName, required final int versionCode}) {
  factory AppNewVersionModel.fromJson(Map<String, Object?> json) {
    if (json case {'version_code': int versionCode, 'version_name': String versionName}) {
      return AppNewVersionModel(versionCode: versionCode, versionName: versionName);
    }

    throw FormatException('Неверный формат JSON для AppNewVersionModel: $json');
  }
}

class const AppVersionInfoModel({
  required final String currentVersionName,
  required final int currentVersionCode,
  final String? storageVersionName,
  final int? storageVersionCode,
}) {
  bool get hasNewVersion => storageVersionCode != null && storageVersionCode! > currentVersionCode;
}
