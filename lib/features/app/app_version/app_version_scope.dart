import 'package:flutter/material.dart';
import 'package:odo24_mobile/features/app/app_version/data/models/app_new_version_model.dart';

class const AppVersionDependenciesScope({
  required super.child,
  required final AppVersionInfoModel appVersion,
  super.key,
}) extends InheritedWidget {
  static AppVersionDependenciesScope of(BuildContext context) {
    final result = context.dependOnInheritedWidgetOfExactType<AppVersionDependenciesScope>();
    assert(result != null, 'No AppVersionDependenciesScope found in context');
    return result!;
  }

  @override
  bool updateShouldNotify(covariant AppVersionDependenciesScope oldWidget) => appVersion != oldWidget.appVersion;
}
