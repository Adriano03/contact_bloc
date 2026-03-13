import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:contact_bloc/models/contact_model.dart';
import 'package:contact_bloc/repositories/contacts_repository.dart';
import 'package:flutter/foundation.dart';

part 'contact_register_update_cubit_state.dart';

class ContactRegisterUpdateCubit extends Cubit<ContactRegisterUpdateCubitState> {
  final ContactsRepository _repository;
  ContactRegisterUpdateCubit({required ContactsRepository repository})
    : _repository = repository,
      super(ContactRegisterUpdateCubitInitialState());

  Future<void> save({required String name, required String email}) async {
    try {
      emit(ContactRegisterUpdateCubitLoadingState());
      await Future.delayed(const Duration(seconds: 3));
      final contact = ContactModel(name: name, email: email);
      await _repository.save(contact);
      emit(ContactRegisterUpdateCubitSuccessState());
    } on Exception catch (e, s) {
      log('Error saving contact: $e', stackTrace: s);
      emit(ContactRegisterUpdateCubitErrorState('Falha ao salvar contato'));
    }
  }

  Future<void> update({required int id, required String name, required String email}) async {
    try {
      emit(ContactRegisterUpdateCubitLoadingState());
      final contact = ContactModel(id: id, name: name, email: email);
      await _repository.update(contact);
      emit(ContactRegisterUpdateCubitSuccessState());
    } on Exception catch (e, s) {
      log('Error updating contact: $e', stackTrace: s);
      emit(ContactRegisterUpdateCubitErrorState('Falha ao atualizar contato'));
    }
  }
}
