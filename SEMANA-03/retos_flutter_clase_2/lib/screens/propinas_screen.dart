import 'package:flutter/material.dart';

class PropinasScreen extends StatefulWidget {
  static const routeName = '/propinas';

  const PropinasScreen({super.key});

  @override
  State<PropinasScreen> createState() => _PropinasScreenState();
}

class _PropinasScreenState extends State<PropinasScreen> {
  final TextEditingController _cuentaController = TextEditingController();

  int _propina = 10;
  int _personas = 1;
  double _montoPorPersona = 0;

  void _calcularCuenta() {
    final double? cuenta = double.tryParse(_cuentaController.text);

    if (cuenta == null || cuenta <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Ingresa un valor válido para la cuenta'),
        ),
      );
      return;
    }

    final double totalConPropina =
        cuenta * (1 + _propina / 100);

    setState(() {
      _montoPorPersona = totalConPropina / _personas;
    });
  }

  void _aumentarPersonas() {
    setState(() {
      _personas++;
    });
  }

  void _disminuirPersonas() {
    if (_personas > 1) {
      setState(() {
        _personas--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('División de Cuenta'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [

            const Text(
              'Calculadora de Propinas',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            // TOTAL DE LA CUENTA
            TextField(
              controller: _cuentaController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Total de la cuenta',
                hintText: 'Ej. 120000',
                prefixIcon: Icon(Icons.attach_money),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 25),

            // PROPINA
            const Text(
              'PROPINA SUGERIDA',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            SegmentedButton<int>(
              segments: const [
                ButtonSegment<int>(
                  value: 10,
                  label: Text('10%'),
                ),
                ButtonSegment<int>(
                  value: 15,
                  label: Text('15%'),
                ),
                ButtonSegment<int>(
                  value: 20,
                  label: Text('20%'),
                ),
              ],
              selected: {_propina},
              onSelectionChanged: (Set<int> seleccion) {
                setState(() {
                  _propina = seleccion.first;
                });
              },
            ),

            const SizedBox(height: 30),

            // PERSONAS
            const Text(
              'PERSONAS',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: _disminuirPersonas,
                  icon: const Icon(Icons.remove),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.grey[300],
                  ),
                ),

                const SizedBox(width: 20),

                Text(
                  '$_personas',
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(width: 20),

                IconButton(
                  onPressed: _aumentarPersonas,
                  icon: const Icon(Icons.add),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.grey[300],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            // BOTÓN CALCULAR
            ElevatedButton.icon(
              onPressed: _calcularCuenta,
              icon: const Icon(Icons.calculate),
              label: const Text('CALCULAR'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
            ),

            const SizedBox(height: 25),

            // RESULTADO
            Card(
              elevation: 5,
              color: Colors.indigo[50],
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Text(
                      'PAGA CADA PERSONA',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: Colors.indigo,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Text(
                      '\$${_montoPorPersona.toStringAsFixed(0)}',
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.indigo,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      'Propina: $_propina%  •  Personas: $_personas',
                      style: const TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}