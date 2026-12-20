sealed class const LoginState() {
  factory LoginState.ready() = LoginReadyState;
  factory LoginState.idle() = LoginWaitingState;
  factory LoginState.success(String email) = LoginSuccessState;
  factory LoginState.failure(String message) = LoginErrorState;
  factory LoginState.goToRegister() = LoginGoToRegisterState;
  factory LoginState.goToPasswordRecovery() = LoginGoToPasswordRecoveryState;

  bool get isWaiting => this is LoginWaitingState;
  bool get isReady => this is LoginReadyState;
}

class const LoginReadyState() extends LoginState;

class const LoginWaitingState() extends LoginState;

class const LoginSuccessState(final String email) extends LoginState {}

class const LoginErrorState(final String message) extends LoginState {}

class const LoginGoToRegisterState() extends LoginState;

class const LoginGoToPasswordRecoveryState() extends LoginState;
