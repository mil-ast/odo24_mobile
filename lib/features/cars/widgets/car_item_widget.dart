import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:odo24_mobile/core/extensions/number_format_extension.dart';
import 'package:odo24_mobile/core/next_odo_information_level_enum.dart';
import 'package:odo24_mobile/core/shared_widgets/dialogs/confirmation_dialog.dart';
import 'package:odo24_mobile/core/shared_widgets/meta_chip.dart';
import 'package:odo24_mobile/core/theme/color_scheme.dart';
import 'package:odo24_mobile/features/cars/bloc/cars_cubit.dart';
import 'package:odo24_mobile/features/cars/data/models/car_model.dart';
import 'package:odo24_mobile/features/cars/widgets/car_public_dialog.dart';

class const CarItemWidget({required final CarModel car, super.key})
    extends StatelessWidget {
  static const _sectionColor = Color(0xFFF7F8FA);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final statusColor = _mostUrgentStatusColor();

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black.withValues(alpha: 0.05)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => context.read<CarsCubit>().onSelectCar(car),
          overlayColor: WidgetStatePropertyAll(
            Colors.black.withValues(alpha: 0.03),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 4, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    _CarAvatar(car: car, statusColor: statusColor),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 7,
                        children: [
                          Text(
                            car.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: theme.colorScheme.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            children: [
                              MetaChip(
                                icon: Icons.edit_rounded,
                                label: '${car.odo.format()} км',
                                tooltip: 'Изменить пробег',
                                large: true,
                                onTap: () => context
                                    .read<CarsCubit>()
                                    .openFormEditODO(car),
                              ),
                              MetaChip(
                                icon: Icons.menu_book_outlined,
                                label: 'Записей: ${car.servicesTotal}',
                                tooltip: 'Скачать сервисную книжку',
                                large: true,
                                onTap: () => _confirmDownloadPdf(context, car),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    _CarActionsMenu(car: car),
                  ],
                ),
                if (car.carExtraDataModel.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 14, right: 8),
                    child: _UpcomingServices(car: car),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _confirmDownloadPdf(BuildContext context, CarModel car) async {
    final isOk = await showConfirmationDialog(
      context,
      title: 'Скачать PDF',
      message:
          'Будет скачана сервисная книжка автомобиля «${car.name}» в формате PDF.',
      btnOkText: 'Скачать',
      btnNoText: 'Отмена',
    );
    if ((isOk ?? false) && context.mounted) {
      await context.read<CarsCubit>().downloadPDF(car);
    }
  }

  Color? _mostUrgentStatusColor() {
    if (car.carExtraDataModel.isEmpty) {
      return null;
    }

    final colors = car.carExtraDataModel.map(
      (e) => nextODOColor(carOdo: car.odo, odo: e.odo, leftOdo: e.leftOdo),
    );

    if (colors.contains(ODO24Colors.alarm)) {
      return ODO24Colors.alarm;
    }
    if (colors.contains(ODO24Colors.warning)) {
      return ODO24Colors.warning;
    }
    return ODO24Colors.success;
  }
}

class const _CarAvatar({required final CarModel car, final Color? statusColor})
    extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: 'Публикация',
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => showCarPublicDialog(context, car),
          borderRadius: BorderRadius.circular(14),
          child: SizedBox(
            width: 48,
            height: 48,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(
                    Icons.directions_car_filled_rounded,
                    size: 26,
                    color: Colors.black38,
                  ),
                ),
                if (car.publicEnabled)
                  Positioned(
                    right: -4,
                    top: -4,
                    child: Container(
                      width: 22,
                      height: 22,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.public_rounded,
                        size: 18,
                        color: Color(0xFF2E9B57),
                      ),
                    ),
                  ),
                if (statusColor != null)
                  Positioned(
                    right: -1,
                    bottom: -1,
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: statusColor,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class const _UpcomingServices({required final CarModel car})
    extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Row(
          spacing: 6,
          children: [
            const Icon(
              Icons.build_circle_outlined,
              size: 17,
              color: Colors.black45,
            ),
            Text(
              'Ближайшее обслуживание',
              style: theme.textTheme.titleSmall?.copyWith(
                color: Colors.black87,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: CarItemWidget._sectionColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 10,
            children: [
              ...car.carExtraDataModel.map(
                (e) => Row(
                  children: [
                    Expanded(
                      child: Text(
                        e.groupName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),
                    const SizedBox(width: 8),
                    MetaChip(
                      icon: Icons.speed_rounded,
                      label: '${e.leftOdo.format()} км',
                      color: nextODOColor(
                        carOdo: car.odo,
                        odo: e.odo,
                        leftOdo: e.leftOdo,
                      ),
                    ),
                    //RemainingOdoBadge(
                    //  leftOdo: e.leftOdo,
                    //  color: nextODOColor(
                    //    carOdo: car.odo,
                    //    odo: e.odo,
                    //    leftOdo: e.leftOdo,
                    //  ),
                    //),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

enum _CarAction() {
  pdf,
  publish,
  edit,
  delete,
}

class const _CarActionsMenu({required final CarModel car})
    extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<_CarAction>(
      icon: const Icon(Icons.more_vert_rounded, color: Colors.black45),
      onSelected: (action) {
        switch (action) {
          case .pdf:
            context.read<CarsCubit>().downloadPDF(car);
          case .publish:
            showCarPublicDialog(context, car);
          case .edit:
            context.read<CarsCubit>().openFormEditCar(car);
          case .delete:
            context.read<CarsCubit>().onClickDeleteCar(car);
        }
      },
      itemBuilder: (context) => [
        PopupMenuItem(
          value: .pdf,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: const Row(
            spacing: 12,
            children: [
              Icon(Icons.picture_as_pdf_outlined),
              Text('Скачать PDF'),
            ],
          ),
        ),
        PopupMenuItem(
          value: .publish,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: const Row(
            spacing: 12,
            children: [Icon(Icons.public_rounded), Text('Публикация')],
          ),
        ),
        PopupMenuItem(
          value: .edit,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: const Row(
            spacing: 12,
            children: [Icon(Icons.edit_outlined), Text('Изменить')],
          ),
        ),
        PopupMenuItem(
          value: .delete,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: const Row(
            spacing: 12,
            children: [
              Icon(Icons.delete_outline_rounded, color: Colors.red),
              Text('Удалить', style: TextStyle(color: Colors.red)),
            ],
          ),
        ),
      ],
    );
  }
}
