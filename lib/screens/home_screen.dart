
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../state/converter_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final converterState = context.watch<ConverterState>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Currency & Unit Converter'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.currency_exchange,
                size: 56,
              ),
              const SizedBox(height: 16),
              const Text(
                'Phase 1C project setup is ready.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Currency conversion, unit conversion, and history screens will be implemented in the development stage.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              Text(
                'Saved conversions: ${converterState.history.length}',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
