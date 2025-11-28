abstract class KalkulatorEvent {}

class DigitPressed extends KalkulatorEvent {
  final String digit;
  DigitPressed(this.digit);
}

class OperatorPressed extends KalkulatorEvent {
  final String operator;
  OperatorPressed(this.operator);
}

class EqualsPressed extends KalkulatorEvent {}

class ClearPressed extends KalkulatorEvent {}
