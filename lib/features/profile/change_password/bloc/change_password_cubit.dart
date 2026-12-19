import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:odo24_mobile/features/auth/data/auth_service.dart';

enum ChangePasswordState() {
  ready,
  successful,
  error,
}

class const ChangePasswordEvent({required final String newPassword, required final String oldPassword}) {}

class ChangePasswordCubit({required final AuthService _authService})
    extends Bloc<ChangePasswordEvent, ChangePasswordState> {
  this : super(ChangePasswordState.ready) {
    on<ChangePasswordEvent>(_onChangePassword);
  }

  void _onChangePassword(ChangePasswordEvent event, emit) async {
    try {
      await _authService.changePassword(event.oldPassword, event.newPassword);
      emit(ChangePasswordState.successful);
    } catch (e) {
      emit(ChangePasswordState.error);
    }
  }
}
