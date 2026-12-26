import 'dart:typed_data';

import 'package:http/http.dart';
import 'package:odo24_mobile/core/app_exception.dart';
import 'package:odo24_mobile/core/http/response_handler.dart';
import 'package:odo24_mobile/features/cars/data/models/car_create_request_model.dart';
import 'package:odo24_mobile/features/cars/data/models/car_model.dart';
import 'package:odo24_mobile/features/cars/data/models/car_public_state_model.dart';
import 'package:odo24_mobile/features/cars/data/models/car_update_request_model.dart';

abstract interface class ICarsDataProvider() {
  Future<List<CarModel>> getMyCars();
  Future<CarModel?> create(CarCreateRequestModel body);
  Future<void> update(CarUpdateRequestModel body);
  Future<void> updateODO(int carID, int odo);
  Future<CarPublicStateModel> setPublic(int carID, bool enabled);
  Future<void> delete(int carID);
  Future<Uint8List> getPDF(int carID);
}

class CarsDataProvider({required final Client _httpClient})
    implements ICarsDataProvider {
  @override
  Future<List<CarModel>> getMyCars() async {
    final api = _httpClient.get(Uri(path: '/api/cars_v2'));
    final json = await ResponseHandler.parseListJSON(api);
    if (json == null) {
      return [];
    }
    return json.map((e) => CarModel.fromJson(e)).toList();
  }

  @override
  Future<CarModel?> create(CarCreateRequestModel body) async {
    final api = _httpClient.post(Uri(path: '/api/cars'), body: body);
    final json = await ResponseHandler.parseJSON(api);
    if (json == null) {
      return null;
    }
    return CarModel.fromJson(json);
  }

  @override
  Future<void> update(CarUpdateRequestModel body) async {
    await _httpClient.put(Uri(path: '/api/cars/${body.carID}'), body: body);
  }

  @override
  Future<void> updateODO(int carID, int odo) async {
    await _httpClient.put(
      Uri(path: '/api/cars/$carID/update_odo'),
      body: {'odo': odo},
    );
  }

  @override
  Future<CarPublicStateModel> setPublic(int carID, bool enabled) async {
    final api = _httpClient.put(
      Uri(path: '/api/cars/$carID/public'),
      body: {'enabled': enabled},
    );
    final json = await ResponseHandler.parseJSON(api);
    if (json == null) {
      throw AppNetworkException(
        'CarSetPublicError',
        'Не удалось изменить публичный доступ',
      );
    }
    return CarPublicStateModel.fromJson(json);
  }

  @override
  Future<void> delete(int carID) async {
    await _httpClient.delete(Uri(path: '/api/cars/$carID'));
  }

  @override
  Future<Uint8List> getPDF(int carID) async {
    final response = await _httpClient.get(
      Uri(path: '/api/$carID/get_pdf'),
      headers: {'accept': 'application/pdf'},
    );

    if (response.statusCode != 200 || response.bodyBytes.isEmpty) {
      throw AppNetworkException(
        'GetPDFError',
        'Не удалось получить PDF',
        details: response.request?.url.toString(),
        statusCode: response.statusCode,
      );
    }

    return response.bodyBytes;
  }
}
