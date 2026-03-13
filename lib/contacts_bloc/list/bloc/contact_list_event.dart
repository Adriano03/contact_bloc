part of 'contact_list_bloc.dart';

@immutable
sealed class ContactListEvent {}

class ContactListFindAll extends ContactListEvent {}

class ContactListDelete extends ContactListEvent {
  final int id;

  ContactListDelete(this.id);
}
