import 'package:bloc/bloc.dart';
import 'package:kalkulator/screens/kalkulator/bloc/kalkulator_event.dart';
import 'package:kalkulator/screens/kalkulator/bloc/kalkulator_state.dart';

class KalkulatorBloc extends Bloc<KalkulatorEvent, KalkulatorState> {
  KalkulatorBloc() : super(KalkulatorState.initial()) {
    on<DigitPressed>(_onDigitPressed);
    on<OperatorPressed>(_onOperatorPressed);
    on<EqualsPressed>(_onEqualsPressed);
    on<ClearPressed>(_onClearPressed);
  }

  void _onDigitPressed(DigitPressed event, Emitter<KalkulatorState> emit) {
    final digit = event.digit;
    String newDisplay = state.display;

    if (state.waitingForSecondOperand) {
      newDisplay = digit == '.' ? '0.' : digit;
      emit(state.copyWith(display: newDisplay, waitingForSecondOperand: false));
      return;
    }

    if (digit == '.' && newDisplay.contains('.')) {
      return;
    }

    if (newDisplay == '0' && digit != '.') {
      newDisplay = digit;
    } else {
      newDisplay += digit;
    }

    emit(state.copyWith(display: newDisplay));
  }

  void _onOperatorPressed(
    OperatorPressed event,
    Emitter<KalkulatorState> emit,
  ) {
    final op = event.operator;

    final double currentValue = double.tryParse(state.display) ?? 0;

    if (state.firstOperand == null) {
      emit(
        state.copyWith(
          firstOperand: currentValue,
          operator: op,
          waitingForSecondOperand: true,
        ),
      );
    } else {
      final result = _calculate(
        state.firstOperand!,
        state.operator!,
        currentValue,
      );

      emit(
        state.copyWith(
          display: _formatResult(result),
          firstOperand: result,
          operator: op,
          waitingForSecondOperand: true,
        ),
      );
    }
  }

  void _onEqualsPressed(EqualsPressed event, Emitter<KalkulatorState> emit) {
    if (state.firstOperand == null || state.operator == null) {
      return;
    }

    final double secondOperand = double.tryParse(state.display) ?? 0;
    final result = _calculate(
      state.firstOperand!,
      state.operator!,
      secondOperand,
    );

    emit(
      KalkulatorState(
        display: _formatResult(result),
        firstOperand: null,
        operator: null,
        waitingForSecondOperand: false,
      ),
    );
  }

  void _onClearPressed(ClearPressed event, Emitter<KalkulatorState> emit) {
    emit(KalkulatorState.initial());
  }

  double _calculate(double a, String operator, double b) {
    switch (operator) {
      case '+':
        return a + b;
      case '-':
        return a - b;
      case '*':
        return a * b;
      case '/':
        if (b == 0) return 0;
        return a / b;
      default:
        return b;
    }
  }

  String _formatResult(double value) {
    if (value % 1 == 0) {
      return value.toInt().toString();
    }
    return value.toString();
  }
}
