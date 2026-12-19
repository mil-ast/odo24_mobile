import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:odo24_mobile/app/dependencies_scope.dart';
import 'package:odo24_mobile/app/odo24app.dart';
import 'package:odo24_mobile/core/http/http_api.dart';
import 'package:odo24_mobile/core/http/middlewares/json_middleware.dart';
import 'package:odo24_mobile/core/http/middlewares/status_code_middleware.dart';
import 'package:odo24_mobile/features/auth/data/auth_data_provider.dart';
import 'package:odo24_mobile/features/auth/data/auth_middleware.dart';
import 'package:odo24_mobile/features/auth/data/auth_repository.dart';
import 'package:odo24_mobile/features/auth/data/auth_service.dart';
import 'package:odo24_mobile/features/cars/data/cars_data_provider.dart';
import 'package:odo24_mobile/features/cars/data/cars_repository.dart';
import 'package:odo24_mobile/features/groups/data/groups_data_provider.dart';
import 'package:odo24_mobile/features/groups/data/groups_repository.dart';
import 'package:odo24_mobile/features/services/data/services_provider.dart';
import 'package:odo24_mobile/features/services/data/services_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class const InitializationScreen({super.key}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(
        body: Center(child: RepaintBoundary(child: CircularProgressIndicator())),
      ),
    );
  }
}

void main() async {
  runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      Intl.defaultLocale = 'ru_RU';

      final sp = await SharedPreferences.getInstance();
      final authDataProvider = AuthDataProvider(sharedPreferences: sp);
      final authRepository = AuthRepository(authDataProvider: authDataProvider);

      final authService = AuthService(authRepository);
      final client = HttpAPI.newHttpClient();
      final httpClient = AppHttpClient(client, [
        const JsonContentTypeMiddleware(),
        AuthMiddleware(authService: authService),
        StatusCodeMiddleware(onUnauthorized: authService.logout),
      ]);
      final httpClientWithoutAuth = AppHttpClient(client, [
        const JsonContentTypeMiddleware(),
        StatusCodeMiddleware(onUnauthorized: authService.logout),
      ]);

      authDataProvider.setHttpClients(httpClient: httpClient, httpClientWithoutAuth: httpClientWithoutAuth);

      final dependencies = Dependencies(
        httpClient: httpClient,
        sharedPreferences: sp,
        methodChannel: const MethodChannel('odo24/channel'),
        authService: authService,
        carsRepository: CarsRepository(carsDataProvider: CarsDataProvider(httpClient: httpClient)),
        groupsRepository: GroupsRepository(groupsDataProvider: GroupsDataProvider(httpClient: httpClient)),
        servicesRepository: ServicesRepository(servicesDataProvider: ServicesDataProvider(httpClient: httpClient)),
      );

      runApp(
        DependenciesScope(
          dependencies: dependencies,
          child: const SafeArea(child: Odo24App()),
        ),
      );
    },
    (error, stack) {
      debugPrint('Err: $error\r\n\r\n$stack');
    },
  );
}
