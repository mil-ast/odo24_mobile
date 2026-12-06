import 'package:odo24_mobile/features/cars/data/models/car_model.dart';

sealed class const CarsState() {
  factory CarsState.ready() = CarsReadyState;
  factory CarsState.idle() = CarsWaitingState;
  factory CarsState.failure(Object err) = CarsErrorState;
  factory CarsState.loaded(List<CarModel> cars) = CarsLoadedState;
  factory CarsState.actionSelect(CarModel car) => CarActionSelectState(car);
  factory CarsState.actionCreate() => const CarActionShowCreateDialogState();
  factory CarsState.actionEdit(CarModel car) => CarActionShowUpdateDialogState(car);
  factory CarsState.actionEditMiliage(CarModel car) => CarActionShowUpdateMiliageDialogState(car);
  factory CarsState.actionDelete(CarModel car) => CarActionShowDeleteDialogState(car);
  factory CarsState.createSuccess() = CarCreateSuccessState;
  factory CarsState.updateSuccess() = CarUpdateSuccessState;
  factory CarsState.deleteSuccess() = CarDeleteSuccessState;

  bool get needBuild => switch (this) {
    CarsReadyState() => true,
    CarsWaitingState() => true,
    CarsErrorState() => true,
    CarsLoadedState() => true,
    CarActionSelectState() => false,
    CarActionShowCreateDialogState() => false,
    CarActionShowUpdateDialogState() => false,
    CarActionShowUpdateMiliageDialogState() => false,
    CarActionShowDeleteDialogState() => false,
    CarCreateSuccessState() => false,
    CarUpdateSuccessState() => false,
    CarDeleteSuccessState() => false,
  };
}

class const CarsReadyState() extends CarsState;

class const CarsWaitingState() extends CarsState;

class CarsErrorState(Object err) extends CarsState {
  final String message;
  this : message = err.toString();
}

class CarsLoadedState(final List<CarModel> cars) extends CarsState {}

class const CarActionSelectState(final CarModel car) extends CarsState {}

class const CarActionShowCreateDialogState() extends CarsState;

class const CarActionShowUpdateDialogState(final CarModel car) extends CarsState {}

class const CarActionShowUpdateMiliageDialogState(final CarModel car) extends CarsState {}

class const CarActionShowDeleteDialogState(final CarModel car) extends CarsState {}

class const CarCreateSuccessState() extends CarsState;

class const CarUpdateSuccessState() extends CarsState;

class const CarDeleteSuccessState() extends CarsState;
