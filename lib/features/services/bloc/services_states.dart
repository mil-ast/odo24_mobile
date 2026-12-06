part of './services_cubit.dart';

sealed class const ServicesState() {
  bool get needBuild => switch (this) {
    ServicesLoadingState() => true,
    ServicesFailureState() => false,
    ServicesShowListState() => true,
    ServicesActionShowCreateDialogState() => false,
    ServicesActionShowUpdateDialogState() => false,
    ServicesActionShowDeleteConfirmationDialogState() => false,
    ServicesCreateSuccessState() => false,
    ServicesUpdateSuccessState() => false,
    ServicesUpdateDeleteState() => false,
    ServiceCarODOConfirmState() => false,
  };
}

class const ServicesLoadingState() extends ServicesState;

class ServicesFailureState(Object err) extends ServicesState {
  final String message;
  this : message = err.toString();
}

class const ServicesShowListState({required final List<ServiceModel> services}) extends ServicesState {}

class const ServicesActionShowUpdateDialogState(final ServiceModel service) extends ServicesState {}

class const ServicesActionShowDeleteConfirmationDialogState(final ServiceModel service) extends ServicesState {}

class const ServicesActionShowCreateDialogState() extends ServicesState;

class const ServicesCreateSuccessState() extends ServicesState;

class const ServicesUpdateSuccessState() extends ServicesState;

class const ServicesUpdateDeleteState() extends ServicesState;

class ServiceCarODOConfirmState({required var ServiceCreateRequestModel body, required var int milleage})
    extends ServicesState {}
