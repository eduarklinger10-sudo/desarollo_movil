import 'package:flutter/material.dart';

class EncuestaScreen extends StatefulWidget {
  static const routeName = '/encuesta';

  const EncuestaScreen({super.key});

  @override
  State<EncuestaScreen> createState() => _EncuestaScreenState();
}

class _EncuestaScreenState extends State<EncuestaScreen> {
  double _calificacion = 8.0;

  bool _velocidad = false;
  bool _amabilidad = false;
  bool _calidad = false;

  String _canalSeleccionado = 'Presencial';

  @override
  Widget build(BuildContext context) {
    // Creamos una lista con los aspectos seleccionados
    final List<String> aspectos = [];

    if (_velocidad) {
      aspectos.add('Velocidad');
    }

    if (_amabilidad) {
      aspectos.add('Amabilidad');
    }

    if (_calidad) {
      aspectos.add('Calidad del producto');
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Encuesta de Satisfacción'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            
            // TÍTULO
            const Text(
              'Califica nuestro servicio',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            // CALIFICACIÓN
            Card(
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const Text(
                      'CALIFICACIÓN (1 - 10)',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      _calificacion.toStringAsFixed(1),
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.indigo,
                      ),
                    ),

                    Slider(
                      value: _calificacion,
                      min: 1.0,
                      max: 10.0,
                      divisions: 9,
                      label: _calificacion.round().toString(),
                      onChanged: (double value) {
                        setState(() {
                          _calificacion = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ASPECTOS
            const Text(
              'ASPECTOS DESTACADOS',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            CheckboxListTile(
              title: const Text('Buena Velocidad'),
              value: _velocidad,
              onChanged: (value) {
                setState(() {
                  _velocidad = value ?? false;
                });
              },
            ),

            CheckboxListTile(
              title: const Text('Amabilidad del Personal'),
              value: _amabilidad,
              onChanged: (value) {
                setState(() {
                  _amabilidad = value ?? false;
                });
              },
            ),

            CheckboxListTile(
              title: const Text('Calidad del producto'),
              value: _calidad,
              onChanged: (value) {
                setState(() {
                  _calidad = value ?? false;
                });
              },
            ),

            const SizedBox(height: 20),

            // CANAL DE ATENCIÓN
            const Text(
              'CANAL DE ATENCIÓN',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Wrap(
              spacing: 10,
              children: [
                ChoiceChip(
                  label: const Text('Presencial'),
                  selected: _canalSeleccionado == 'Presencial',
                  onSelected: (selected) {
                    if (selected) {
                      setState(() {
                        _canalSeleccionado = 'Presencial';
                      });
                    }
                  },
                ),

                ChoiceChip(
                  label: const Text('Virtual'),
                  selected: _canalSeleccionado == 'Virtual',
                  onSelected: (selected) {
                    if (selected) {
                      setState(() {
                        _canalSeleccionado = 'Virtual';
                      });
                    }
                  },
                ),

                ChoiceChip(
                  label: const Text('Telefónico'),
                  selected: _canalSeleccionado == 'Telefónico',
                  onSelected: (selected) {
                    if (selected) {
                      setState(() {
                        _canalSeleccionado = 'Telefónico';
                      });
                    }
                  },
                ),
              ],
            ),

            const SizedBox(height: 25),

            // RESUMEN
            Card(
              elevation: 5,
              color: Colors.indigo[50],
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Text(
                      'RESUMEN REGISTRADO',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.indigo,
                      ),
                    ),

                    const SizedBox(height: 15),

                    Text(
                      'Calificación: ${_calificacion.round()}/10',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      aspectos.isEmpty
                          ? 'No has seleccionado aspectos'
                          : 'Aspectos: ${aspectos.join(', ')}',
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 8),

                    Text(
                      'Canal: $_canalSeleccionado',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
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