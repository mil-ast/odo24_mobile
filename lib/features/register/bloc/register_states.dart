part of 'register_cubit.dart';

sealed class const RegisterState() {
  factory RegisterState.ready() = RegisterReadyState;
  factory RegisterState.waiting() = RegisterWaitingState;
  factory RegisterState.openEmailConfirmation(String email, String password) = RegisterOpenEmailConfirmationState;
  factory RegisterState.success() = RegisterSuccessState;
  factory RegisterState.message(String message) = RegisterMessageState;
  factory RegisterState.failure(Object message) => RegisterErrorState(message.toString());

  bool get isWaiting => this is RegisterWaitingState;
  bool get isReady => this is RegisterReadyState;
  bool get isSuccess => this is RegisterOpenEmailConfirmationState;
  bool get isCompeted => this is RegisterSuccessState;
  bool get hasError => this is RegisterErrorState;
}

class const RegisterReadyState() extends RegisterState;

class const RegisterWaitingState() extends RegisterState;

class const RegisterOpenEmailConfirmationState(final String email, final String password) extends RegisterState {}

class const RegisterSuccessState() extends RegisterState;

class const RegisterMessageState(final String message) extends RegisterState {}

class const RegisterErrorState(final String message) extends RegisterState {}
