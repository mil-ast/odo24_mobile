part of 'groups_cubit.dart';

sealed class const GroupsState() {
  factory GroupsState.waiting() = GroupsWaitingState;
  factory GroupsState.failure(Object err) = GroupsFailureState;
  factory GroupsState.loaded(List<GroupModel> groups) = GroupsLoadedState;
  factory GroupsState.actionCreate() = GroupsActionShowCreateDialogState;
  factory GroupsState.createSuccess() = GroupsCreateSuccessState;
  factory GroupsState.updateSuccess() = GroupsUpdateSuccessState;
  factory GroupsState.deleteSuccess() = GroupsDeleteSuccessState;

  bool get needBuild => switch (this) {
    GroupsWaitingState() => true,
    GroupsFailureState() => false,
    GroupsLoadedState() => true,
    GroupsEmptyGroupsState() => true,
    GroupsActionShowCreateDialogState() => false,
    GroupsOnSelectState() => false,
    GroupsCreateSuccessState() => false,
    GroupsUpdateSuccessState() => false,
    GroupsDeleteSuccessState() => false,
    GroupsActionShowUpdateDialogState() => false,
    GroupsDeleteShowConfirmDialogState() => false,
  };
}

class const GroupsWaitingState() extends GroupsState;

class GroupsFailureState(Object err) extends GroupsState {
  final String message;
  this : message = err.toString();
}

class const GroupsLoadedState(final List<GroupModel> groups) extends GroupsState {}

class const GroupsEmptyGroupsState() extends GroupsState;

class const GroupsActionShowCreateDialogState() extends GroupsState;

class const GroupsActionShowUpdateDialogState(final GroupModel group) extends GroupsState {}

class const GroupsOnSelectState(final GroupModel group) extends GroupsState {}

class const GroupsCreateSuccessState() extends GroupsState;

class const GroupsUpdateSuccessState() extends GroupsState;

class const GroupsDeleteSuccessState() extends GroupsState;

class const GroupsDeleteShowConfirmDialogState(final GroupModel group) extends GroupsState {}
