import 'package:flutter/material.dart';
import 'package:odo24_mobile/features/auth/data/auth_service.dart';
import 'package:odo24_mobile/features/auth/login/login_screen.dart';

class const AuthGuard({required final Widget child, super.key}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: AuthService.instance.authState,
      initialData: AuthService.instance.isAuth,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting && !snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final isAuth = snapshot.data ?? false;
        if (isAuth) {
          return child;
        }
        return const LoginScreen();
      },
    );
  }
}
