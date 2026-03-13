part of 'contact_register_update_bloc.dart';

@immutable
sealed class ContactRegisterEvent {}

class ContactRegisterUpdateInitialEvent extends ContactRegisterEvent {}

class ContactRegisterSaveEvent extends ContactRegisterEvent {
  final String name;
  final String email;
  ContactRegisterSaveEvent({required this.name, required this.email});
}

class ContactRegisterUpdateEvent extends ContactRegisterEvent {
  final int id;
  final String name;
  final String email;
  ContactRegisterUpdateEvent({required this.id, required this.name, required this.email});
}
