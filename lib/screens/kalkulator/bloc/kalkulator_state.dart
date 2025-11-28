class KalkulatorState {
  final String display;
  final double? firstOperand;
  final String? operator;
  final bool waitingForSecondOperand;

  const KalkulatorState({
    required this.display,
    this.firstOperand,
    this.operator,
    this.waitingForSecondOperand = false,
  });

  factory KalkulatorState.initial() {
    return const KalkulatorState(
      display: '0',
      firstOperand: null,
      operator: null,
      waitingForSecondOperand: false,
    );
  }

  KalkulatorState copyWith({
    String? display,
    double? firstOperand,
    String? operator,
    bool? waitingForSecondOperand,
  }) {
    return KalkulatorState(
      display: display ?? this.display,
      firstOperand: firstOperand ?? this.firstOperand,
      operator: operator ?? this.operator,
      waitingForSecondOperand:
          waitingForSecondOperand ?? this.waitingForSecondOperand,
    );
  }
}
