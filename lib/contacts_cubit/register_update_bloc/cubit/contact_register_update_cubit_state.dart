part of 'contact_register_update_cubit.dart';

@immutable
sealed class ContactRegisterUpdateCubitState {}

final class ContactRegisterUpdateCubitInitialState extends ContactRegisterUpdateCubitState {}

final class ContactRegisterUpdateCubitLoadingState extends ContactRegisterUpdateCubitState {}

final class ContactRegisterUpdateCubitSuccessState extends ContactRegisterUpdateCubitState {}

final class ContactRegisterUpdateCubitErrorState extends ContactRegisterUpdateCubitState {
  final String message;

  ContactRegisterUpdateCubitErrorState(this.message);
}
