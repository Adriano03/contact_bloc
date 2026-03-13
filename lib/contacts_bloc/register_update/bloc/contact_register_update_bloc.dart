import 'dart:async';
import 'dart:developer';

import 'package:contact_bloc/models/contact_model.dart';
import 'package:contact_bloc/repositories/contacts_repository.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'contact_register_update_event.dart';
part 'contact_register_update_state.dart';

class ContactRegisterUpdateBloc extends Bloc<ContactRegisterEvent, ContactRegisterUpdateState> {
  final ContactsRepository _repository;

  ContactRegisterUpdateBloc({required ContactsRepository repository})
    : _repository = repository,
      super(ContactRegisterUpdateInitialState()) {
    on<ContactRegisterSaveEvent>(_save);
    on<ContactRegisterUpdateEvent>(_update);
  }

  Future<void> _save(ContactRegisterSaveEvent event, Emitter<ContactRegisterUpdateState> emit) async {
    try {
      emit(ContactRegisterLoadingState());
      await Future.delayed(const Duration(seconds: 3));
      final contact = ContactModel(name: event.name, email: event.email);
      await _repository.save(contact);
      emit(ContactRegisterUpdateSuccessState());
    } on Exception catch (e, s) {
      log('Error saving contact: $e', stackTrace: s);
      emit(ContactRegisterUpdateErrorState('Falha ao salvar contato'));
    }
  }

  Future<void> _update(ContactRegisterUpdateEvent event, Emitter<ContactRegisterUpdateState> emit) async {
    try {
      emit(ContactRegisterLoadingState());
      final contact = ContactModel(id: event.id, name: event.name, email: event.email);
      await _repository.update(contact);
      emit(ContactRegisterUpdateSuccessState());
    } on Exception catch (e, s) {
      log('Error updating contact: $e', stackTrace: s);
      emit(ContactRegisterUpdateErrorState('Falha ao atualizar contato'));
    }
  }
}
