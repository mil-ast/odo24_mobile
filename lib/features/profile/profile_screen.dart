import 'package:flutter/material.dart';
import 'package:odo24_mobile/core/shared_widgets/app_card/app_card.dart';
import 'package:odo24_mobile/core/shared_widgets/scaffold/app_scaffold.dart';
import 'package:odo24_mobile/core/shared_widgets/scaffold/app_scroll_body.dart';
import 'package:odo24_mobile/features/app/app_version/app_version_scope.dart';
import 'package:odo24_mobile/features/dependencies_scope.dart';
import 'package:odo24_mobile/features/profile/about/about_screen.dart';
import 'package:odo24_mobile/features/profile/change_password/change_password_screen.dart';

class const ProfileScreen({super.key}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final dependencies = DependenciesScope.of(context);
    final theme = Theme.of(context);
    final hasNewVersion = AppVersionDependenciesScope.of(context).appVersion.hasNewVersion;

    return AppScaffold(
      title: 'Профиль',
      body: AppScrollBody(
        child: AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ListTile(
                tileColor: Colors.white,
                title: const Text('Изменить пароль'),
                leading: const Icon(Icons.password_outlined),
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const ChangePasswordScreen()));
                },
                trailing: const Icon(Icons.chevron_right),
              ),
              ListTile(
                tileColor: Colors.white,
                title: const Text('О приложении'),
                subtitle: hasNewVersion
                    ? Text(
                        'Доступна новая версия',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey),
                      )
                    : null,
                leading: hasNewVersion
                    ? const Badge(child: Icon(Icons.app_shortcut_rounded))
                    : const Icon(Icons.app_shortcut_rounded),
                onTap: () {
                  Navigator.of(context).push<void>(MaterialPageRoute(builder: (context) => const AboutScreen()));
                },
                trailing: const Icon(Icons.chevron_right),
              ),
              ListTile(
                tileColor: Colors.white,
                title: Text('Выйти из профиля', style: TextStyle(color: theme.colorScheme.error)),
                leading: Icon(Icons.logout, color: theme.colorScheme.error),
                onTap: () {
                  Navigator.of(context).popUntil((route) => route.isFirst);
                  dependencies.authService.logout().ignore();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
