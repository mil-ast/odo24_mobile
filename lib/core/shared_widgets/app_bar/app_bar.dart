import 'package:flutter/material.dart';

class const CustomAppBar({
  super.key,
  required final bool automaticallyImplyLeading,
  required final String title,
  final String? subTitle,
  final List<Widget>? actions,
}) extends StatelessWidget implements PreferredSizeWidget {
  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: true,
      automaticallyImplyLeading: automaticallyImplyLeading,
      title: Text(title, style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.white)),
      actions: actions,
      bottom: subTitle != null
          ? PreferredSize(
              preferredSize: Size.zero,
              child: Text(subTitle!, style: Theme.of(context).appBarTheme.titleTextStyle),
            )
          : null,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(72);
}
