part of 'app_version_cubit.dart';

sealed class AppVersionState {
  const new();
}

class AppVersionLoadingState extends AppVersionState {
  const new();
}

class AppVersionInfoState extends AppVersionState {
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
}
