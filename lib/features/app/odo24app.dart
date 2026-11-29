import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:odo24_mobile/core/theme/odo24_theme.dart';
import 'package:odo24_mobile/features/app/app_version/app_version_scope.dart';
import 'package:odo24_mobile/features/app/app_version/bloc/app_version_cubit.dart';
import 'package:odo24_mobile/features/app/app_version/data/app_version_repository.dart';
import 'package:odo24_mobile/features/app/app_version/data/models/app_new_version_model.dart';
import 'package:odo24_mobile/features/auth_guard.dart';
import 'package:odo24_mobile/features/dependencies_scope.dart';
import 'package:odo24_mobile/features/home/home_screen.dart';

class Odo24App extends StatelessWidget {
  static final navigatorKey = GlobalKey<NavigatorState>();

  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AppVersionCubit(
        appVersionRepository: AppVersionRepository(httpClient: DependenciesScope.of(context).httpClient),
      )..fetchVersions(),
      child: BlocBuilder<AppVersionCubit, AppVersionState>(
        builder: (context, state) {
          final appVersion = switch (state) {
            AppVersionInfoState() => AppVersionInfoModel(
              currentVersionName: state.currentVersionName,
              currentVersionCode: state.currentVersionCode,
              storageVersionName: state.storageVersionName,
              storageVersionCode: state.storageVersionCode,
            ),
            AppVersionLoadingState() => null,
          };

          return MaterialApp(
            title: 'ODO24.mobile',
            navigatorKey: navigatorKey,
            debugShowCheckedModeBanner: false,
            theme: ODO24Theme.lightTheme,
            debugShowMaterialGrid: false,
            localizationsDelegates: const [
              GlobalWidgetsLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: const [Locale('ru', 'RU')],
            locale: const Locale('ru', 'RU'),
            builder: (context, child) {
              final content = child ?? const SizedBox.shrink();
              if (appVersion == null) {
                return content;
              }
              return AppVersionDependenciesScope(appVersion: appVersion, child: content);
            },
            home: switch (state) {
              AppVersionLoadingState() => const Center(child: CircularProgressIndicator()),
              AppVersionInfoState() => const AuthGuard(child: HomeScreen()),
            },
          );
        },
      ),
    );
  }
}
