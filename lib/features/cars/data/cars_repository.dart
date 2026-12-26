import 'dart:typed_data';

import 'package:odo24_mobile/features/cars/data/cars_data_provider.dart';
import 'package:odo24_mobile/features/cars/data/models/car_create_request_model.dart';
import 'package:odo24_mobile/features/cars/data/models/car_model.dart';
import 'package:odo24_mobile/features/cars/data/models/car_public_state_model.dart';
import 'package:odo24_mobile/features/cars/data/models/car_update_request_model.dart';

abstract interface class ICarsRepository() {
  Future<List<CarModel>> getMyCars();
  Future<CarModel> create(CarCreateRequestModel body);
  Future<void> update(CarUpdateRequestModel body);
  Future<void> updateODO(int carID, int odo);
  Future<CarPublicStateModel> setPublic(int carID, bool enabled);
  Future<void> delete(CarModel car);
  Future<Uint8List> getPDF(int carID);
}

class CarsRepository({required final ICarsDataProvider _carsDataProvider})
    implements ICarsRepository {
  @override
  Future<List<CarModel>> getMyCars() {
    return _carsDataProvider.getMyCars();
  }

  @override
  Future<CarModel> create(CarCreateRequestModel body) async {
    final result = await _carsDataProvider.create(body);
    if (result == null) {
      throw Exception('Произошла ошибка при создании авто');
    }
    return result;
  }

  @override
  Future<void> update(CarUpdateRequestModel body) {
    return _carsDataProvider.update(body);
  }

  @override
  Future<void> updateODO(int carID, int odo) {
    return _carsDataProvider.updateODO(carID, odo);
  }

  @override
  Future<CarPublicStateModel> setPublic(int carID, bool enabled) {
    return _carsDataProvider.setPublic(carID, enabled);
  }

  @override
  Future<void> delete(CarModel car) {
    return _carsDataProvider.delete(car.carID);
  }

  @override
  Future<Uint8List> getPDF(int carID) {
    return _carsDataProvider.getPDF(carID);
  }
}
