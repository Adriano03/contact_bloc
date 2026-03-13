part of 'contact_list_bloc.dart';

@immutable
abstract class ContactListState {}

class ContactListInitialState extends ContactListState {}

class ContactListLoadingState extends ContactListState {}

class ContactListDataState extends ContactListState {
  final List<ContactModel> contacts;

  ContactListDataState({required this.contacts});
}

class ContactListErrorState extends ContactListState {
  final String message;

  ContactListErrorState({required this.message});
}
