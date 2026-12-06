import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:odo24_mobile/features/app/app_version/data/app_version_repository.dart';
import 'package:package_info_plus/package_info_plus.dart';

part 'app_version_states.dart';

class AppVersionCubit({required final AppVersionRepository _appVersionRepository}) extends Cubit<AppVersionState> {
  this : super(const AppVersionLoadingState());

  Future<void> fetchVersions() async {
    emit(const AppVersionLoadingState());

    final (currentVersion, newVersion) = await (
      PackageInfo.fromPlatform(),
      _appVersionRepository.checkNewVersion().timeout(const Duration(seconds: 2)).catchError((_) => null),
    ).wait;

    final currentVersionCode = int.parse(currentVersion.buildNumber);

    emit(
      AppVersionInfoState(
        currentVersionName: currentVersion.version,
        currentVersionCode: currentVersionCode,
        storageVersionName: newVersion?.versionName,
        storageVersionCode: newVersion?.versionCode,
      ),
    );
  }
}
