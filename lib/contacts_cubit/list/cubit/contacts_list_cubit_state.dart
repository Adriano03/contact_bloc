part of 'contacts_list_cubit.dart';

@immutable
sealed class ContactsListCubitState {}

final class ContactsListInitial extends ContactsListCubitState {}

final class ContactsListCubitLoading extends ContactsListCubitState {}

final class ContactsListCubitData extends ContactsListCubitState {
  final List<ContactModel> contacts;

  ContactsListCubitData({required this.contacts});
}

final class ContactsListCubitError extends ContactsListCubitState {
  final String message;

  ContactsListCubitError({required this.message});
}
