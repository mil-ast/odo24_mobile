import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:odo24_mobile/app/app_version/app_version_scope.dart';
import 'package:odo24_mobile/core/configs/configs.dart';
import 'package:odo24_mobile/core/shared_widgets/scaffold/app_scaffold.dart';
import 'package:odo24_mobile/core/shared_widgets/scaffold/app_scroll_body.dart';
import 'package:odo24_mobile/core/theme/color_scheme.dart';
import 'package:url_launcher/url_launcher.dart';

class const AboutScreen({super.key}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'О приложении',
      body: AppScrollBody(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 16,
          children: [
            const _HeroCard(),
            const _SectionTitle('О проекте'),
            const _FeaturesCard(),
            const _SectionTitle('Ссылки и контакты'),
            _ContactsCard(
              onOpenSite: () => _openSite(context),
              onSendEmail: () => _sendEmail(context),
              onOpenSource: () => _openGitlab(context),
              onDonate: () => _openDonate(context),
            ),
            const AppVersionWidget(),
          ],
        ),
      ),
    );
  }

  Future<void> _sendEmail(BuildContext context) async {
    final emailLaunchUri = Uri(
      scheme: 'mailto',
      path: AppConfig.email,
      queryParameters: {'subject': 'Сервисная книжка автомобиля', 'body': 'Текст сообщения'},
    );

    await _launchExternal(context, emailLaunchUri, 'Не удалось открыть почтовый клиент');
  }

  Future<void> _openGitlab(BuildContext context) async {
    final url = Uri.parse(AppConfig.gitlabURL);
    await _launchExternal(context, url, 'Не удалось открыть ссылку', external: true);
  }

  Future<void> _openSite(BuildContext context) async {
    final url = Uri.parse(AppConfig.siteURL);
    await _launchExternal(context, url, 'Не удалось открыть ссылку', external: true);
  }

  Future<void> _openDonate(BuildContext context) async {
    final url = Uri.parse(AppConfig.donateURL);
    await _launchExternal(context, url, 'Не удалось открыть ссылку', external: true);
  }
}

Future<void> _launchExternal(BuildContext context, Uri uri, String errorMessage, {bool external = false}) async {
  final messenger = ScaffoldMessenger.maybeOf(context);
  try {
    if (!await canLaunchUrl(uri)) {
      messenger?.showSnackBar(SnackBar(content: Text(errorMessage)));
      return;
    }
    final launched = await launchUrl(uri, mode: external ? LaunchMode.externalApplication : LaunchMode.platformDefault);
    if (!launched) {
      messenger?.showSnackBar(SnackBar(content: Text(errorMessage)));
    }
  } catch (e) {
    messenger?.showSnackBar(SnackBar(content: Text(errorMessage)));
  }
}

class const _HeroCard() extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return _AboutCard(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          spacing: 6,
          children: [
            SvgPicture.asset('assets/logo_v2.svg', width: 72, height: 72),
            const SizedBox(height: 10),
            Text(
              'Сервисная книжка автомобиля',
              textAlign: TextAlign.center,
              style: theme.textTheme.titleLarge?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              'Обслуживание, пробег и расходы — всё в одном месте.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(color: Colors.black54, height: 1.35),
            ),
            const Divider(),
            const AppVersionWidget(),
          ],
        ),
      ),
    );
  }
}

class const _SectionTitle(final String title) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 2),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(color: Colors.black87, fontWeight: FontWeight.w600),
      ),
    );
  }
}

class const _FeaturesCard() extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const _AboutCard(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 18,
          children: [
            _FeatureRow(
              icon: Icons.money_off_outlined,
              color: Color(0xFF2E7D32),
              title: 'Бесплатно и без рекламы',
              description: 'Приложение не является коммерческим, в нём нет платных функций, подписок и рекламы.',
            ),
            _FeatureRow(
              icon: Icons.monitor_heart_outlined,
              color: Color(0xFF1565C0),
              title: 'Поддерживаем своими силами',
              description: 'Поддержка и развитие приложения осуществляется своими силами.\nМы сами оплачиваем аренду серверов и поддержку инфраструктуры, чтобы сервис оставался доступным для всех.',
            ),
            _FeatureRow(
              icon: Icons.free_breakfast_outlined,
              color: Color(0xFFC2185B),
              title: 'Делаем на энтузиазме',
              description: 'Мы создаем этот продукт на энтузиазме, чтобы упростить жизнь владельцам авто.\nПросим вас отнестись с пониманием, если на пути встретятся какие-то недоработки или ошибки.',
            ),
            _FeatureRow(
              icon: Icons.healing_outlined,
              color: Color(0xFFEF6C00),
              title: 'Помогите стать лучше',
              description: 'Вы можете помочь нам стать лучше и сообщить об ошибках или предложить новые идеи.',
            ),
            _FeatureRow(
              icon: Icons.code_outlined,
              color: Color(0xFF6D4C41),
              title: 'Открытый исходный код',
              description:
                  'Весь исходный код открыт и любой желающий может внести свой вклад в развитие. Вся информация ниже.',
            ),
          ],
        ),
      ),
    );
  }
}

class const _FeatureRow({
  required final IconData icon,
  required final Color color,
  required final String title,
  required final String description,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        Container(
          width: 38,
          height: 38,
          alignment: Alignment.center,
          decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(12)),
          child: Icon(icon, size: 20, color: color),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 4,
            children: [
              Text(
                title,
                style: theme.textTheme.titleSmall?.copyWith(color: Colors.black87, fontWeight: FontWeight.w600),
              ),
              Text(description, style: theme.textTheme.bodyMedium?.copyWith(color: Colors.black54, height: 1.35)),
            ],
          ),
        ),
      ],
    );
  }
}

class const _ContactsCard({
  required final VoidCallback onOpenSite,
  required final VoidCallback onSendEmail,
  required final VoidCallback onOpenSource,
  required final VoidCallback onDonate,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return _AboutCard(
      child: Column(
        children: [
          _ContactTile(icon: Icons.language_rounded, title: 'Сайт', subtitle: AppConfig.siteURL, onTap: onOpenSite),
          const _ContactDivider(),
          _ContactTile(
            icon: Icons.mail_outline_rounded,
            title: 'Написать нам',
            subtitle: AppConfig.email,
            onTap: onSendEmail,
          ),
          const _ContactDivider(),
          _ContactTile(
            icon: Icons.code_rounded,
            title: 'Исходный код',
            subtitle: AppConfig.gitlabURL.replaceFirst(RegExp(r'^https?://'), ''),
            onTap: onOpenSource,
          ),
          const _ContactDivider(),
          _ContactTile(
            icon: Icons.favorite_rounded,
            iconColor: const Color(0xFFE53935),
            title: 'Помочь проекту',
            subtitle: 'Добровольный перевод на развитие ODO24',
            onTap: onDonate,
          ),
        ],
      ),
    );
  }
}

class const _ContactTile({
  required final IconData icon,
  required final String title,
  required final String subtitle,
  required final VoidCallback onTap,
  final Color? iconColor,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = iconColor ?? Colors.black45;

    return ListTile(
      contentPadding: const EdgeInsets.fromLTRB(16, 6, 12, 6),
      onTap: onTap,
      leading: Container(
        width: 38,
        height: 38,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: iconColor?.withValues(alpha: 0.12) ?? Colors.black.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, size: 20, color: color),
      ),
      title: Text(
        title,
        style: theme.textTheme.titleSmall?.copyWith(color: Colors.black87, fontWeight: FontWeight.w600),
      ),
      subtitle: Text(
        subtitle,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: theme.textTheme.bodySmall?.copyWith(color: Colors.black45),
      ),
      trailing: const Icon(Icons.open_in_new_rounded, size: 18, color: Colors.black26),
    );
  }
}

class const _ContactDivider() extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Divider(height: 1, thickness: 1, indent: 66, endIndent: 16, color: Color(0xFFEDEFF2));
  }
}

class const _AboutCard({required final Widget child}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.black.withValues(alpha: 0.05)),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 12, offset: const Offset(0, 4))],
      ),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        clipBehavior: Clip.antiAlias,
        child: child,
      ),
    );
  }
}

class const AppVersionWidget({super.key}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appVersion = AppVersionDependenciesScope.of(context).appVersion;
    final hasNewVersion = appVersion.hasNewVersion;
    final linkColor = ODO24LightThemeColors.active;

    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: 8,
      children: [
        Text(
          hasNewVersion
              ? 'Доступна новая версия ${appVersion.storageVersionName}+${appVersion.storageVersionCode}'
              : 'Самая актуальная версия — на сайте',
          textAlign: TextAlign.center,
          style: theme.textTheme.bodySmall?.copyWith(color: Colors.black45),
        ),
        Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(100),
            ),
            child: Text(
              '${appVersion.currentVersionName}+${appVersion.currentVersionCode}',
              style: theme.textTheme.labelMedium?.copyWith(color: Colors.black45, fontWeight: FontWeight.w500),
            ),
          ),
        ),
        if (hasNewVersion)
          Center(
            child: TextButton.icon(
              onPressed: () =>
                  _launchExternal(context, Uri.parse(AppConfig.siteURL), 'Не удалось открыть ссылку', external: true),
              style: TextButton.styleFrom(
                foregroundColor: linkColor,
                backgroundColor: linkColor.withValues(alpha: 0.08),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                shape: const StadiumBorder(),
                textStyle: theme.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w500),
              ),
              icon: const Icon(Icons.open_in_new_rounded, size: 16),
              label: const Text('Обновить на сайте'),
            ),
          ),
      ],
    );
  }
}
