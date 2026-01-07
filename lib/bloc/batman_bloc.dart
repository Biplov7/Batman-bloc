import 'package:batman_bloc/bloc/batman_bloc_event.dart';
import 'package:batman_bloc/bloc/batman_bloc_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BatmanBloc extends Bloc<BatmanBlocEvent, BatmanBlocState> {
  BatmanBloc() : super(BatmanBlocState(0)) {
    on<IncrementCounter>((event, emit) {
      emit(BatmanBlocState(state.count + 1));
    });

    on<DecrementCounter>((event, emit) {
      emit(BatmanBlocState(state.count - 1));
    });

    on<ZeroCounter>((event, emit) {
      emit(BatmanBlocState(0));
    });
  }
}
