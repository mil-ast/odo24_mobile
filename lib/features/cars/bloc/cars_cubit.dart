import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:odo24_mobile/features/cars/bloc/cars_states.dart';
import 'package:odo24_mobile/features/cars/data/cars_repository.dart';
import 'package:odo24_mobile/features/cars/data/models/car_create_request_model.dart';
import 'package:odo24_mobile/features/cars/data/models/car_model.dart';
import 'package:odo24_mobile/features/cars/data/models/car_public_state_model.dart';
import 'package:odo24_mobile/features/cars/data/models/car_update_request_model.dart';

class CarsCubit({
  required final ICarsRepository _carsRepository,
  required final MethodChannel _methodChannel,
}) extends Cubit<CarsState> {
  /// Последнее состояние со списком авто: нужно, чтобы корректно вернуться
  /// к нему после закрытия диалога без изменений.
  CarsState _lastLoadedState = CarsState.ready();

  this : super(CarsState.ready());

  @override
  void emit(CarsState state) {
    if (state is CarsLoadedState) {
      _lastLoadedState = state;
    }
    super.emit(state);
  }

  Future<void> getAllCars() async {
    try {
      emit(CarsState.idle());
      final cars = (await _carsRepository.getMyCars())..sort();
      emit(CarsState.loaded(cars));
    } catch (e) {
      emit(CarsState.failure(e));
    }
  }

  void onSelectCar(CarModel car) {
    emit(CarsState.actionSelect(car));
  }

  void openFormCreateCar() {
    emit(CarsState.actionCreate());
  }

  /// Возвращает экран из состояния диалога к последнему списку авто.
  ///
  /// Нужно потому, что `CarActionShowCreateDialogState` — const-состояние:
  /// без сброса повторный `emit` того же состояния игнорируется и FAB
  /// перестаёт открывать диалог после его закрытия.
  void closeAction() {
    if (state is CarActionShowCreateDialogState) {
      emit(_lastLoadedState);
    }
  }

  Future<void> downloadPDF(CarModel car) async {
    try {
      final bytes = await _carsRepository.getPDF(car.carID);
      await _methodChannel.invokeMethod<void>('openPDF', <String, Object>{
        'bytes': bytes,
        'fileName': 'service_book_${car.carID}.pdf',
      });
    } catch (e) {
      emit(CarsState.failure(e));
    }
  }

  void openFormEditCar(CarModel car) {
    emit(CarsState.actionEdit(car));
  }

  void openFormEditODO(CarModel car) {
    emit(CarsState.actionEditMiliage(car));
  }

  void onClickDeleteCar(CarModel car) {
    emit(CarsState.actionDelete(car));
  }

  Future<void> create(CarCreateRequestModel model) async {
    try {
      await _carsRepository.create(model);
      emit(CarsState.createSuccess());

      final cars = (await _carsRepository.getMyCars())..sort();
      emit(CarsState.loaded(cars));
    } catch (e) {
      emit(CarsState.failure(e));
    }
  }

  Future<void> edit(CarUpdateRequestModel model) async {
    try {
      await _carsRepository.update(model);
      emit(CarsState.updateSuccess());
      getAllCars();
    } catch (e) {
      emit(CarsState.failure(e));
    }
  }

  Future<void> updateODO(int carID, int odo) async {
    try {
      await _carsRepository.updateODO(carID, odo);
      emit(CarsState.updateSuccess());
      getAllCars();
    } catch (e) {
      emit(CarsState.failure(e));
    }
  }

  Future<CarPublicStateModel> setPublic(int carID, bool enabled) async {
    final state = await _carsRepository.setPublic(carID, enabled);
    await getAllCars();
    return state;
  }

  Future<void> delete(CarModel car) async {
    try {
      await _carsRepository.delete(car);
      emit(CarsState.deleteSuccess());
      getAllCars();
    } catch (e) {
      emit(CarsState.failure(e));
    }
  }
}
