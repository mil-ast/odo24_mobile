import 'package:flutter/material.dart';
import 'package:odo24_mobile/features/cars/data/models/car_model.dart';

final class const GroupsDependencies({required final CarModel selectedCar}) {}

class const GroupsDependenciesScope({required super.child, required final GroupsDependencies dependencies, super.key})
    extends InheritedWidget {
  static GroupsDependencies? maybeOf(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<GroupsDependenciesScope>()?.dependencies;
  }

  static GroupsDependencies of(BuildContext context) {
    final GroupsDependencies? result = maybeOf(context);
    assert(result != null, 'No GroupsDependenciesScope found in context');
    return result!;
  }

  @override
  bool updateShouldNotify(covariant GroupsDependenciesScope oldWidget) => dependencies != oldWidget.dependencies;
}
