part of 'app_version_cubit.dart';

sealed class const AppVersionState();

class const AppVersionLoadingState() extends AppVersionState;

class const AppVersionInfoState({
  required final String currentVersionName,
  required final int currentVersionCode,
  final String? storageVersionName,
  final int? storageVersionCode,
}) extends AppVersionState {}
