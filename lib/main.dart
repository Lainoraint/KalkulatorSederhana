import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kalkulator/screens/kalkulator/bloc/kalkulator_bloc.dart';
import 'package:kalkulator/screens/kalkulator/page/kalkulator_page.dart';

void main() {
  runApp(const KalkulatorApp());
}

class KalkulatorApp extends StatelessWidget {
  const KalkulatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => KalkulatorBloc(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Kalkulator',
        theme: ThemeData(primarySwatch: Colors.blue),
        home: const KalkulatorPage(),
      ),
    );
  }
}
