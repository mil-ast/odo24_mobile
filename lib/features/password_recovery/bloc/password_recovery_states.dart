part of 'password_recovery_cubit.dart';

sealed class const PasswordRecoveryState() {
  const factory PasswordRecoveryState.ready() = PasswordRecoveryReadyState;
  const factory PasswordRecoveryState.waiting() = PasswordRecoveryWaitingState;

  const factory PasswordRecoveryState.codeSentSuccessfully({required String email, required String password}) =
      PasswordRecoveryFormCodeSentSuccessfullyState;

  const factory PasswordRecoveryState.successfully() = PasswordRecoveryFormSuccessfullState;

  const factory PasswordRecoveryState.failure(String message) = PasswordRecoveryFailureState;

  bool get isReady => this is PasswordRecoveryReadyState;
  bool get isWaiting => this is PasswordRecoveryWaitingState;
  bool get isSuccess => this is PasswordRecoveryFormCodeSentSuccessfullyState;
  bool get isCompeted => this is PasswordRecoveryFormSuccessfullState;
  bool get hasError => this is PasswordRecoveryFailureState;
}

final class const PasswordRecoveryReadyState() extends PasswordRecoveryState;

// код подтверждения успешно отправлен
final class const PasswordRecoveryFormCodeSentSuccessfullyState({
  required final String email,
  required final String password,
}) extends PasswordRecoveryState {}

// восстановление пароля успешно
final class const PasswordRecoveryFormSuccessfullState() extends PasswordRecoveryState;

final class const PasswordRecoveryWaitingState() extends PasswordRecoveryState;

final class const PasswordRecoveryFailureState(final String message) extends PasswordRecoveryState {}
