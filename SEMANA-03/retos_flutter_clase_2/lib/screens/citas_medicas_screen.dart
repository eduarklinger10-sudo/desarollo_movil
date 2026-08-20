import 'package:flutter/material.dart';

class CitasMedicasScreen extends StatefulWidget {
  static const routeName = '/citas-medicas';

  const CitasMedicasScreen({super.key});

  @override
  State<CitasMedicasScreen> createState() => _CitasMedicasScreenState();
}

class _CitasMedicasScreenState extends State<CitasMedicasScreen> {
  String _especialidad = 'Medicina General';

  DateTime? _fechaSeleccionada;

  String _tipoAtencion = 'Presencial';

  bool _citaConfirmada = false;

  // ----------------------------------------------------------
  // SELECCIONAR FECHA
  // ----------------------------------------------------------

  Future<void> _seleccionarFecha() async {
    final DateTime? fecha = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2027),
    );

    if (fecha != null) {
      setState(() {
        _fechaSeleccionada = fecha;
        _citaConfirmada = false;
      });
    }
  }

  // ----------------------------------------------------------
  // FORMATEAR FECHA
  // ----------------------------------------------------------

  String _formatearFecha(DateTime fecha) {
    return '${fecha.day.toString().padLeft(2, '0')}/'
        '${fecha.month.toString().padLeft(2, '0')}/'
        '${fecha.year}';
  }

  // ----------------------------------------------------------
  // CONFIRMAR CITA
  // ----------------------------------------------------------

  void _confirmarCita() {
    if (_fechaSeleccionada == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Primero debes seleccionar una fecha'),
        ),
      );
      return;
    }

    setState(() {
      _citaConfirmada = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('¡Cita confirmada correctamente!'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Agendamiento de Citas'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [

            // ------------------------------------------------
            // ENCABEZADO
            // ------------------------------------------------

            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Icon(
                      Icons.medical_services,
                      size: 55,
                      color: Colors.indigo,
                    ),

                    const SizedBox(height: 10),

                    const Text(
                      'Agenda tu cita médica',
                      style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 5),

                    const Text(
                      'Selecciona la especialidad y fecha de tu consulta',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            // ------------------------------------------------
            // ESPECIALIDAD
            // ------------------------------------------------

            const Text(
              'ESPECIALIDAD MÉDICA',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            DropdownButtonFormField<String>(
              value: _especialidad,

              decoration: const InputDecoration(
                labelText: 'Especialidad',
                prefixIcon: Icon(Icons.local_hospital),
                border: OutlineInputBorder(),
              ),

              items: const [
                DropdownMenuItem(
                  value: 'Medicina General',
                  child: Text('Medicina General'),
                ),

                DropdownMenuItem(
                  value: 'Odontología',
                  child: Text('Odontología'),
                ),

                DropdownMenuItem(
                  value: 'Pediatría',
                  child: Text('Pediatría'),
                ),
              ],

              onChanged: (value) {
                setState(() {
                  _especialidad = value!;
                  _citaConfirmada = false;
                });
              },
            ),

            const SizedBox(height: 25),

            // ------------------------------------------------
            // FECHA
            // ------------------------------------------------

            const Text(
              'FECHA DE LA CITA',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            OutlinedButton.icon(
              onPressed: _seleccionarFecha,
              icon: const Icon(Icons.calendar_month),
              label: Text(
                _fechaSeleccionada == null
                    ? 'Seleccionar fecha'
                    : 'Cambiar fecha',
              ),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
            ),

            const SizedBox(height: 10),

            if (_fechaSeleccionada != null)
              Card(
                color: Colors.indigo[50],
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.event,
                        color: Colors.indigo,
                      ),

                      const SizedBox(width: 10),

                      Text(
                        _formatearFecha(_fechaSeleccionada!),
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.indigo,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

            const SizedBox(height: 25),

            // ------------------------------------------------
            // TIPO DE ATENCIÓN
            // ------------------------------------------------

            const Text(
              'TIPO DE ATENCIÓN',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Wrap(
              spacing: 10,
              children: [

                ChoiceChip(
                  label: const Text('Presencial'),
                  avatar: const Icon(Icons.person),
                  selected: _tipoAtencion == 'Presencial',

                  onSelected: (selected) {
                    if (selected) {
                      setState(() {
                        _tipoAtencion = 'Presencial';
                        _citaConfirmada = false;
                      });
                    }
                  },
                ),

                ChoiceChip(
                  label: const Text('Virtual'),
                  avatar: const Icon(Icons.videocam),
                  selected: _tipoAtencion == 'Virtual',

                  onSelected: (selected) {
                    if (selected) {
                      setState(() {
                        _tipoAtencion = 'Virtual';
                        _citaConfirmada = false;
                      });
                    }
                  },
                ),
              ],
            ),

            const SizedBox(height: 30),

            // ------------------------------------------------
            // BOTÓN DE CONFIRMACIÓN
            // ------------------------------------------------

            ElevatedButton.icon(
              onPressed: _confirmarCita,
              icon: const Icon(Icons.check_circle),
              label: const Text(
                'GENERAR TICKET DE CONFIRMACIÓN',
              ),

              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  vertical: 16,
                ),
              ),
            ),

            const SizedBox(height: 25),

            // ------------------------------------------------
            // TICKET
            // ------------------------------------------------

            if (_citaConfirmada)
              Card(
                elevation: 6,
                color: Colors.green[50],

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: const BorderSide(
                    color: Colors.green,
                    width: 1.5,
                  ),
                ),

                child: Padding(
                  padding: const EdgeInsets.all(20),

                  child: Column(
                    children: [

                      const Icon(
                        Icons.check_circle,
                        color: Colors.green,
                        size: 50,
                      ),

                      const SizedBox(height: 10),

                      const Text(
                        'CITA CONFIRMADA',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),

                      const Divider(height: 25),

                      Text(
                        'Especialidad: $_especialidad',
                        style: const TextStyle(
                          fontSize: 16,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        'Fecha: ${_formatearFecha(_fechaSeleccionada!)}',
                        style: const TextStyle(
                          fontSize: 16,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        'Atención: $_tipoAtencion',
                        style: const TextStyle(
                          fontSize: 16,
                        ),
                      ),

                      const SizedBox(height: 15),

                      const Text(
                        'Ticket Virtual generado correctamente.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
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

