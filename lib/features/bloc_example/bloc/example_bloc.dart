import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'example_event.dart';
part 'example_state.dart';

class ExampleBloc extends Bloc<ExampleEvent, ExampleState> {
  ExampleBloc() : super(ExampleInitialState()) {
    on<ExampleFindNameEvent>(_findNames);
    on<ExampleRemoveNameEvent>(_removeName);
    on<ExampleAddNameEvent>(_addName);
  }

  FutureOr<void> _findNames(ExampleFindNameEvent event, Emitter<ExampleState> emit) async {
    final names = ['John', 'Jane', 'Doe', 'Smith', 'Alice', 'Bob'];
    await Future.delayed(Duration(seconds: 2));
    emit(ExampleStateData(names: names));
  }

  FutureOr<void> _addName(ExampleAddNameEvent event, Emitter<ExampleState> emit) {
    final currentState = state;
    if (currentState is ExampleStateData) {
      final names = [...currentState.names, event.name];
      emit(ExampleStateData(names: names));
    }
  }

  FutureOr<void> _removeName(ExampleRemoveNameEvent event, Emitter<ExampleState> emit) {
    final currentState = state;
    if (currentState is ExampleStateData) {
      final names = [...currentState.names];

      names.retainWhere((element) => element != event.name);
      emit(ExampleStateData(names: names));
    }
  }
}
