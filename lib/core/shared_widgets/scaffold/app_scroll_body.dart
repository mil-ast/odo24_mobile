import 'package:flutter/material.dart';

/// Прокручиваемое содержимое короткого экрана поверх подложки [AppScaffold].
class const AppScrollBody({
  required final Widget child,
  final bool fillViewport = false,
  final EdgeInsets padding = const EdgeInsets.fromLTRB(12, 16, 12, 24),
  final ScrollPhysics? physics,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final viewport = constraints.maxHeight;
        final minHeight = viewport.isFinite
            ? (viewport - padding.vertical).clamp(0.0, double.infinity).toDouble()
            : 0.0;

        return SingleChildScrollView(
          physics: physics,
          padding: padding,
          child: fillViewport
              ? ConstrainedBox(
                  constraints: BoxConstraints(minHeight: minHeight),
                  child: child,
                )
              : child,
        );
      },
    );
  }
}
