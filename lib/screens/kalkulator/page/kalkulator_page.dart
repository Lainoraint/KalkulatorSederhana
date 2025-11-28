import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kalkulator/screens/kalkulator/bloc/kalkulator_bloc.dart';
import 'package:kalkulator/screens/kalkulator/bloc/kalkulator_event.dart';
import 'package:kalkulator/screens/kalkulator/bloc/kalkulator_state.dart';
import 'package:kalkulator/screens/kalkulator/widgets/button_kalku.dart';

class KalkulatorPage extends StatelessWidget {
  const KalkulatorPage({Key? key}) : super(key: key);

  void _onButtonPressed(BuildContext context, String label) {
    final bloc = context.read<KalkulatorBloc>();

    if (RegExp(r'^[0-9]$').hasMatch(label)) {
      bloc.add(DigitPressed(label));
    } else if (label == '.') {
      bloc.add(DigitPressed('.'));
    } else if (['+', '-', '*', '/'].contains(label)) {
      bloc.add(OperatorPressed(label));
    } else if (label == '=') {
      bloc.add(EqualsPressed());
    } else if (label == 'C') {
      bloc.add(ClearPressed());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 0,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                alignment: Alignment.bottomRight,
                color: Colors.grey.shade200,
                child: BlocBuilder<KalkulatorBloc, KalkulatorState>(
                  builder: (context, state) {
                    return Text(
                      state.display,
                      style: const TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                      ),
                    );
                  },
                ),
              ),
            ),

            const SizedBox(height: 8),

            Expanded(
              flex: 3,
              child: Column(
                children: [
                  Row(
                    children: [
                      ButtonKalku(
                        label: '7',
                        onTap: () => _onButtonPressed(context, '7'),
                      ),
                      ButtonKalku(
                        label: '8',
                        onTap: () => _onButtonPressed(context, '8'),
                      ),
                      ButtonKalku(
                        label: '9',
                        onTap: () => _onButtonPressed(context, '9'),
                      ),
                      ButtonKalku(
                        label: '/',
                        onTap: () => _onButtonPressed(context, '/'),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      ButtonKalku(
                        label: '4',
                        onTap: () => _onButtonPressed(context, '4'),
                      ),
                      ButtonKalku(
                        label: '5',
                        onTap: () => _onButtonPressed(context, '5'),
                      ),
                      ButtonKalku(
                        label: '6',
                        onTap: () => _onButtonPressed(context, '6'),
                      ),
                      ButtonKalku(
                        label: 'x',
                        onTap: () => _onButtonPressed(context, '*'),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      ButtonKalku(
                        label: '1',
                        onTap: () => _onButtonPressed(context, '1'),
                      ),
                      ButtonKalku(
                        label: '2',
                        onTap: () => _onButtonPressed(context, '2'),
                      ),
                      ButtonKalku(
                        label: '3',
                        onTap: () => _onButtonPressed(context, '3'),
                      ),
                      ButtonKalku(
                        label: '-',
                        onTap: () => _onButtonPressed(context, '-'),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      ButtonKalku(
                        label: 'C',
                        onTap: () => _onButtonPressed(context, 'C'),
                      ),
                      ButtonKalku(
                        label: '0',
                        onTap: () => _onButtonPressed(context, '0'),
                      ),
                      ButtonKalku(
                        label: '=',
                        onTap: () => _onButtonPressed(context, '='),
                      ),
                      ButtonKalku(
                        label: '+',
                        onTap: () => _onButtonPressed(context, '+'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
