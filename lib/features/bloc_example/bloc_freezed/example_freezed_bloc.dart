import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'example_freezed_state.dart';
part 'example_freezed_bloc.freezed.dart';
part 'example_freezed_event.dart';

class ExampleFreezedBloc extends Bloc<ExampleFreezedEvent, ExampleFreezedState> {
  ExampleFreezedBloc() : super(ExampleFreezedState.initial()) {
    on<_ExampleFreezedEventFindNames>(_findNames);
    on<_ExampleFreezedEventAddName>(_addName);
    on<_ExampleFreezedEventRemoveName>(_removeName);
  }

  FutureOr<void> _findNames(_ExampleFreezedEventFindNames event, Emitter<ExampleFreezedState> emit) async {
    emit(ExampleFreezedState.loading());
    final names = ['John', 'Jane', 'Doe', 'Smith', 'Alice', 'Bob'];
    await Future.delayed(Duration(seconds: 3));
    emit(ExampleFreezedState.data(names: names));
  }

  Future<void> _addName(_ExampleFreezedEventAddName event, Emitter<ExampleFreezedState> emit) async {
    final names = state.maybeWhen(data: (names) => names, orElse: () => const <String>[]);

    emit(
      ExampleFreezedState.showBanner(names: names, message: 'Aguarde! O nome ${event.name} está sendo adicionado...'),
    );
    await Future.delayed(Duration(seconds: 3));

    final newNames = [...names, event.name];
    emit(ExampleFreezedState.data(names: newNames));
  }

  FutureOr<void> _removeName(_ExampleFreezedEventRemoveName event, Emitter<ExampleFreezedState> emit) {
    final names = state.maybeWhen(data: (names) => names, orElse: () => const <String>[]);

    final newNames = [...names];

    newNames.retainWhere((element) => element != event.name);
    emit(ExampleFreezedState.data(names: newNames));
  }
}
