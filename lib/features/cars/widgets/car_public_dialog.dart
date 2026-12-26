import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:odo24_mobile/core/configs/configs.dart';
import 'package:odo24_mobile/core/shared_widgets/dialogs/error_dialog.dart';
import 'package:odo24_mobile/core/theme/color_scheme.dart';
import 'package:odo24_mobile/features/cars/bloc/cars_cubit.dart';
import 'package:odo24_mobile/features/cars/data/models/car_model.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

Future<void> showCarPublicDialog(BuildContext context, CarModel car) {
  final cubit = context.read<CarsCubit>();
  return showDialog<void>(
    context: context,
    builder: (context) => BlocProvider.value(
      value: cubit,
      child: Dialog(
        backgroundColor: Colors.white,
        insetPadding: const EdgeInsets.all(24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: CarPublicDialog(car: car),
        ),
      ),
    ),
  );
}

class const CarPublicDialog({required final CarModel car, super.key})
    extends StatefulWidget {
  @override
  State<CarPublicDialog> createState() => _CarPublicDialogState();
}

class _CarPublicDialogState() extends State<CarPublicDialog> {
  late bool _enabled;
  String? _token;
  var _saving = false;

  @override
  void initState() {
    super.initState();
    _enabled = widget.car.publicEnabled;
    _token = widget.car.publicToken;
  }

  String? get _publicURL {
    final token = _token;
    if (!_enabled || token == null || token.isEmpty) {
      return null;
    }
    return AppConfig.publicCarURL(token);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final publicURL = _publicURL;

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 14,
            children: [
              Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: ODO24LightThemeColors.active.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.public_rounded,
                  size: 24,
                  color: ODO24LightThemeColors.active,
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 4,
                  children: [
                    Text(
                      'Публикация',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      'Откройте карточку «${widget.car.name}» по ссылке. Её можно отправить или скопировать.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: Colors.black54,
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          CheckboxListTile(
            value: _enabled,
            onChanged: _saving ? null : (value) => _setEnabled(value ?? false),
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            title: Text(_enabled ? 'Вкл' : 'Откл'),
            subtitle: const Text('Публичный доступ к странице автомобиля'),
          ),
          if (publicURL != null) ...[
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFF7F8FA),
                borderRadius: BorderRadius.circular(12),
              ),
              child: InkWell(
                onTap: _saving ? null : () => _openURL(publicURL),
                child: Text(
                  publicURL,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.primary,
                    decoration: TextDecoration.underline,
                    decorationColor: theme.colorScheme.primary,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 8,
              children: [
                OutlinedButton.icon(
                  onPressed: _saving ? null : () => _copyURL(publicURL),
                  icon: const Icon(Icons.copy_rounded),
                  label: const Text('Скопировать'),
                ),
                FilledButton.icon(
                  onPressed: _saving ? null : () => _shareURL(publicURL),
                  icon: const Icon(Icons.share_rounded),
                  label: const Text('Поделиться'),
                ),
              ],
            ),
          ],
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: Navigator.of(context).pop,
              child: const Text('Закрыть'),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _setEnabled(bool enabled) async {
    setState(() => _saving = true);
    try {
      final state = await context.read<CarsCubit>().setPublic(
        widget.car.carID,
        enabled,
      );
      if (!mounted) return;
      setState(() {
        _enabled = state.publicEnabled;
        _token = state.publicToken;
      });
    } catch (e) {
      if (!mounted) return;
      await showErrorDialog(context, title: 'Ошибка', message: e.toString());
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }

  Future<void> _copyURL(String url) async {
    await Clipboard.setData(ClipboardData(text: url));
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Ссылка скопирована')));
  }

  Future<void> _shareURL(String url) async {
    await SharePlus.instance.share(
      ShareParams(text: url, subject: 'Сервисная книжка ${widget.car.name}'),
    );
  }

  Future<void> _openURL(String url) async {
    final uri = Uri.parse(url);
    final messenger = ScaffoldMessenger.maybeOf(context);
    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched) {
        messenger?.showSnackBar(
          const SnackBar(content: Text('Не удалось открыть ссылку')),
        );
      }
    } catch (_) {
      messenger?.showSnackBar(
        const SnackBar(content: Text('Не удалось открыть ссылку')),
      );
    }
  }
}
