import 'package:flutter/material.dart';

class const AppCardTitle({
  required final String title,
  final Widget? action,
  final Color? titleColor = Colors.white,
  final Color? backgroundColor,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        color: backgroundColor ?? Theme.of(context).colorScheme.secondary,
        border: Border.all(color: backgroundColor ?? Colors.transparent),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 5, 20),
        child: action != null
            ? Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(color: titleColor)),
                  action!,
                ],
              )
            : Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(color: titleColor)),
      ),
    );
  }
}

class const AppCard({final AppCardTitle? title, final Widget? child, super.key}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(22),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ?title,
          if (child != null)
            Padding(
              padding: title != null
                  ? const EdgeInsetsGeometry.fromLTRB(20, 40, 20, 40)
                  : const EdgeInsetsGeometry.all(20),
              child: child,
            ),
        ],
      ),
    );
  }
}
