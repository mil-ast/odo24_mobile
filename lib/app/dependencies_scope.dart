import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart';
import 'package:odo24_mobile/features/auth/data/auth_service.dart';
import 'package:odo24_mobile/features/cars/data/cars_repository.dart';
import 'package:odo24_mobile/features/groups/data/groups_repository.dart';
import 'package:odo24_mobile/features/services/data/services_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

final class const Dependencies({
  required final Client httpClient,
  required final SharedPreferences sharedPreferences,
  required final MethodChannel methodChannel,
  required final AuthService authService,
  required final ICarsRepository carsRepository,
  required final IGroupsRepository groupsRepository,
  required final IServicesRepository servicesRepository,
}) {}

class const DependenciesScope({required super.child, required final Dependencies dependencies, super.key})
    extends InheritedWidget {
  static Dependencies? maybeOf(BuildContext context) {
    return context.getInheritedWidgetOfExactType<DependenciesScope>()?.dependencies;
  }

  static Dependencies of(BuildContext context) {
    final Dependencies? result = maybeOf(context);
    assert(result != null, 'No DependenciesScope found in context');
    return result!;
  }

  @override
  bool updateShouldNotify(covariant DependenciesScope oldWidget) => dependencies != oldWidget.dependencies;
}
