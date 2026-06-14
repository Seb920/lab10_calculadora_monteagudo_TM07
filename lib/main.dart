import 'package:flutter/material.dart';
import 'package:forui/forui.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora',
      builder: (context, child) => FTheme(
        data: FThemes.neutral.light.touch,
        child: child!,
      ),
      home: const CalculadoraScreen(),
    );
  }
}

class CalculadoraScreen extends StatefulWidget {
  const CalculadoraScreen({super.key});

  @override
  State<CalculadoraScreen> createState() => _CalculadoraScreenState();
}

class _CalculadoraScreenState extends State<CalculadoraScreen> {
  final _num1Controller = TextEditingController();
  final _num2Controller = TextEditingController();
  String _resultado = '';

  double get _a => double.tryParse(_num1Controller.text) ?? 0;
  double get _b => double.tryParse(_num2Controller.text) ?? 0;

  void _calcular(String operacion) {
    double res;
    switch (operacion) {
      case 'suma':
        res = _a + _b;
        break;
      case 'resta':
        res = _a - _b;
        break;
      case 'multi':
        res = _a * _b;
        break;
      case 'division':
        if (_b == 0) {
          setState(() => _resultado = 'Error: división por 0');
          return;
        }
        res = _a / _b;
        break;
      case 'potencia':
        res = pow(_a, _b).toDouble();
        break;
      case 'raiz':
        if (_a < 0) {
          setState(() => _resultado = 'Error: raíz de negativo');
          return;
        }
        res = sqrt(_a);
        break;
      default:
        return;
    }
    setState(() => _resultado = 'Resultado: $res');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calculadora Flutter + Forui')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Campo Número 1
            TextField(
              controller: _num1Controller,
              decoration: const InputDecoration(
                labelText: 'Número 1',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 12),
            // Campo Número 2
            TextField(
              controller: _num2Controller,
              decoration: const InputDecoration(
                labelText: 'Número 2 (no aplica en raíz)',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            // Botones con Forui
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                FButton(
                  onPress: () => _calcular('suma'),
                  child: const Text('+ Suma'),
                ),
                FButton(
                  onPress: () => _calcular('resta'),
                  child: const Text('- Resta'),
                ),
                FButton(
                  onPress: () => _calcular('multi'),
                  child: const Text('x Multiplicar'),
                ),
                FButton(
                  onPress: () => _calcular('division'),
                  child: const Text('/ Dividir'),
                ),
                FButton(
                  onPress: () => _calcular('potencia'),
                  child: const Text('^ Potencia'),
                ),
                FButton(
                  onPress: () => _calcular('raiz'),
                  child: const Text('√ Raíz'),
                ),
              ],
            ),
            const SizedBox(height: 24),
            // Resultado
            if (_resultado.isNotEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  _resultado,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
          ],
        ),
      ),
    );
  }
}