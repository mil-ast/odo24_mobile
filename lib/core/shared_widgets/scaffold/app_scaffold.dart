import 'package:flutter/material.dart';
import 'package:odo24_mobile/core/shared_widgets/app_bar/app_bar.dart';
import 'package:odo24_mobile/core/theme/color_scheme.dart';

class const AppScaffold({
  super.key,
  final bool automaticallyImplyLeading = true,
  final String? title,
  final String? subTitle,
  required final Widget body,
  final List<Widget>? appBarActions,
  final Widget? floatingActionButton,
  final List<Widget>? persistentFooterButtons,
  final EdgeInsetsGeometry padding = const EdgeInsets.all(10),
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: title != null
          ? CustomAppBar(
              automaticallyImplyLeading: automaticallyImplyLeading,
              title: title!,
              subTitle: subTitle,
              actions: appBarActions,
            )
          : null,
      persistentFooterButtons: persistentFooterButtons,
      persistentFooterAlignment: AlignmentDirectional.center,
      floatingActionButton: floatingActionButton,
      body: Padding(
        padding: padding,
        child: ClipRRect(
          borderRadius: title != null
              ? const BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20))
              : BorderRadius.zero,
          child: Material(
            color: ODO24LightThemeColors.surfaceMuted,
            borderRadius: const BorderRadius.all(Radius.circular(20)),
            clipBehavior: Clip.antiAlias,
            child: body,
          ),
        ),
      ),
    );
  }
}
