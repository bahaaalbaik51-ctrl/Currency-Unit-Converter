import 'package:flutter/material.dart';

import 'screens/home_screen.dart';
import 'state/converter_state.dart';

class CurrencyUnitConverterApp extends StatefulWidget {
  const CurrencyUnitConverterApp({super.key});

  @override
  State<CurrencyUnitConverterApp> createState() =>
      _CurrencyUnitConverterAppState();
}

class _CurrencyUnitConverterAppState extends State<CurrencyUnitConverterApp> {
  late final ConverterState converterState;

  @override
  void initState() {
    super.initState();
    converterState = ConverterState();
  }

  @override
  void dispose() {
    converterState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Currency & Unit Converter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: HomeScreen(state: converterState),
    );
  }
}
