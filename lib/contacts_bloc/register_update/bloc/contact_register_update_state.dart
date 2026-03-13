part of 'contact_register_update_bloc.dart';

@immutable
sealed class ContactRegisterUpdateState {}

class ContactRegisterUpdateInitialState extends ContactRegisterUpdateState {}

class ContactRegisterLoadingState extends ContactRegisterUpdateState {}

class ContactRegisterUpdateSuccessState extends ContactRegisterUpdateState {}

class ContactRegisterUpdateErrorState extends ContactRegisterUpdateState {
  final String message;

  ContactRegisterUpdateErrorState(this.message);
}
