import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:contact_bloc/models/contact_model.dart';
import 'package:contact_bloc/repositories/contacts_repository.dart';
import 'package:flutter/foundation.dart';
part 'contacts_list_cubit_state.dart';

class ContactsListCubit extends Cubit<ContactsListCubitState> {
  final ContactsRepository _repository;
  ContactsListCubit({required ContactsRepository repository}) : _repository = repository, super(ContactsListInitial());

  Future<void> findAll() async {
    try {
      emit(ContactsListCubitLoading());
      final contacts = await _repository.findAll();
      await Future.delayed(Duration(seconds: 2));
      emit(ContactsListCubitData(contacts: contacts));
    } on Exception catch (e, s) {
      log('Error fetching contacts: $e', stackTrace: s);
      emit(ContactsListCubitError(message: 'Erro ao buscar contatos'));
    }
  }

  Future<void> delete({required int id}) async {
    try {
      emit(ContactsListCubitLoading());
      await _repository.delete(id);
      findAll();
    } on Exception catch (e, s) {
      log('Error deleting contact: $e', stackTrace: s);
      emit(ContactsListCubitError(message: 'Erro ao deletar contato'));
    }
  }
}
