abstract class PinState {
  final String pin;

  const PinState(this.pin);
}

class PinInitial extends PinState {
  const PinInitial() : super('');
}

class PinAdded extends PinState {
  const PinAdded(super.pin);
}

class PinDeleted extends PinState {
  const PinDeleted(super.pin);
}
