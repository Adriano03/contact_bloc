import 'dart:async';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:contact_bloc/models/contact_model.dart';
import 'package:contact_bloc/repositories/contacts_repository.dart';
import 'package:flutter/foundation.dart';

part 'contact_list_event.dart';
part 'contact_list_state.dart';

class ContactListBloc extends Bloc<ContactListEvent, ContactListState> {
  final ContactsRepository _repository;

  ContactListBloc({required ContactsRepository repository})
    : _repository = repository,
      super(ContactListInitialState()) {
    on<ContactListFindAll>(_findAll);
    on<ContactListDelete>(_delete);
  }

  Future<void> _findAll(ContactListFindAll event, Emitter<ContactListState> emit) async {
    try {
      emit(ContactListLoadingState());
      final contacts = await _repository.findAll();
      await Future.delayed(Duration(seconds: 2));
      emit(ContactListDataState(contacts: contacts));
    } on Exception catch (e, s) {
      log('Error fetching contacts: $e', stackTrace: s);
      emit(ContactListErrorState(message: 'Erro ao buscar contatos'));
    }
  }

  Future<void> _delete(ContactListDelete event, Emitter<ContactListState> emit) async {
    try {
      emit(ContactListLoadingState());
      await _repository.delete(event.id);
      add(ContactListFindAll());
    } on Exception catch (e, s) {
      log('Error deleting contact: $e', stackTrace: s);
      emit(ContactListErrorState(message: 'Erro ao deletar contato'));
    }
  }
}
