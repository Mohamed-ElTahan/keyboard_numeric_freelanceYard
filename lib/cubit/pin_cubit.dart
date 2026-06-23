import 'package:flutter_bloc/flutter_bloc.dart';
import 'pin_state.dart';

class PinCubit extends Cubit<PinState> {
  PinCubit() : super(const PinInitial());

  void addDigit(String digit) {
    if (state.pin.length < 4) {
      emit(PinAdded(state.pin + digit));
    }
  }

  void removeLastDigit() {
    if (state.pin.isNotEmpty) {
      emit(PinDeleted(state.pin.substring(0, state.pin.length - 1)));
    }
  }
}
