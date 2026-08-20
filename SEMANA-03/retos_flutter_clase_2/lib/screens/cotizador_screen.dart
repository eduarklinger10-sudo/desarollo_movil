import 'package:flutter/material.dart';

class CotizadorScreen extends StatefulWidget {
  static const routeName = '/cotizador';

  const CotizadorScreen({super.key});

  @override
  State<CotizadorScreen> createState() => _CotizadorScreenState();
}

class _CotizadorScreenState extends State<CotizadorScreen> {
  final TextEditingController _pesoController = TextEditingController();

  String _ciudadSeleccionada = 'Bogotá';
  String _tipoEnvio = 'Estándar';
  bool _tieneSeguro = false;

  double _total = 0;

  void _calcularTotal() {
    final double? peso = double.tryParse(_pesoController.text);

    if (peso == null || peso <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Ingresa un peso válido'),
        ),
      );
      return;
    }

    double costoCiudad = 0;

    switch (_ciudadSeleccionada) {
      case 'Bogotá':
        costoCiudad = 8000;
        break;
      case 'Medellín':
        costoCiudad = 12000;
        break;
      case 'Cali':
        costoCiudad = 14000;
        break;
    }

    double costoVelocidad = 0;

    switch (_tipoEnvio) {
      case 'Express':
        costoVelocidad = 5000;
        break;
      case 'Super Express':
        costoVelocidad = 10000;
        break;
    }

    final double costoSeguro = _tieneSeguro ? 3000 : 0;

    setState(() {
      _total =
          costoCiudad +
          (peso * 2000) +
          costoVelocidad +
          costoSeguro;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cotizador de Envíos'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _pesoController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Peso en Kg',
                hintText: 'Ej. 2.5',
                prefixIcon: Icon(Icons.scale),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            DropdownButtonFormField<String>(
              value: _ciudadSeleccionada,
              decoration: const InputDecoration(
                labelText: 'Ciudad de destino',
                prefixIcon: Icon(Icons.location_on),
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: 'Bogotá',
                  child: Text('Bogotá (\$8.000)'),
                ),
                DropdownMenuItem(
                  value: 'Medellín',
                  child: Text('Medellín (\$12.000)'),
                ),
                DropdownMenuItem(
                  value: 'Cali',
                  child: Text('Cali (\$14.000)'),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  _ciudadSeleccionada = value!;
                });
              },
            ),

            const SizedBox(height: 20),

            const Text(
              'Tipo de envío',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            RadioListTile<String>(
              title: const Text('Estándar (+ \$0)'),
              value: 'Estándar',
              groupValue: _tipoEnvio,
              onChanged: (value) {
                setState(() {
                  _tipoEnvio = value!;
                });
              },
            ),

            RadioListTile<String>(
              title: const Text('Express (+ \$5.000)'),
              value: 'Express',
              groupValue: _tipoEnvio,
              onChanged: (value) {
                setState(() {
                  _tipoEnvio = value!;
                });
              },
            ),

            RadioListTile<String>(
              title: const Text('Super Express (+ \$10.000)'),
              value: 'Super Express',
              groupValue: _tipoEnvio,
              onChanged: (value) {
                setState(() {
                  _tipoEnvio = value!;
                });
              },
            ),

            SwitchListTile(
              title: const Text('Seguro de Mercancía'),
              subtitle: const Text('+ \$3.000'),
              value: _tieneSeguro,
              onChanged: (value) {
                setState(() {
                  _tieneSeguro = value;
                });
              },
            ),

            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: _calcularTotal,
              icon: const Icon(Icons.calculate),
              label: const Text('CALCULAR TOTAL'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
            ),

            const SizedBox(height: 25),

            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Text(
                      'VALOR TOTAL COTIZADO',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '\$${_total.toStringAsFixed(0)}',
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.indigo,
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