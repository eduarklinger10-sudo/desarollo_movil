import 'package:flutter/material.dart';
import '../models/medico.dart';

class DetalleMedicoScreen extends StatelessWidget {
  final Medico medico;

  const DetalleMedicoScreen({
    super.key,
    required this.medico,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],

      appBar: AppBar(
        title: const Text("Detalle del Médico"),
        centerTitle: true,
        backgroundColor: Colors.red.shade700,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [

            CircleAvatar(
              radius: 55,
              backgroundColor: Colors.red.shade700,
              child: const Icon(
                Icons.medical_services,
                size: 60,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 25),

            Card(
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),

              child: Padding(
                padding: const EdgeInsets.all(20),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Text(
                      medico.nombre,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const Divider(height: 30),

                    ListTile(
                      leading: const Icon(Icons.favorite, color: Colors.red),
                      title: const Text("Especialidad"),
                      subtitle: Text(medico.especialidad),
                    ),

                    ListTile(
                      leading: const Icon(Icons.work),
                      title: const Text("Experiencia"),
                      subtitle: Text("${medico.anosExperiencia} años"),
                    ),

                    ListTile(
                      leading: const Icon(Icons.attach_money),
                      title: const Text("Consulta"),
                      subtitle: Text("\$${medico.precioConsulta.toStringAsFixed(0)}"),
                    ),

                    ListTile(
                      leading: Icon(
                        medico.disponibleHoy
                            ? Icons.check_circle
                            : Icons.cancel,
                        color: medico.disponibleHoy
                            ? Colors.green
                            : Colors.red,
                      ),

                      title: const Text("Disponible Hoy"),

                      subtitle: Text(
                        medico.disponibleHoy
                            ? "Sí"
                            : "No",
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton.icon(
              icon: const Icon(Icons.calendar_month),

              label: const Text(
                "RESERVAR CITA",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade700,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),

              onPressed: () {

                ScaffoldMessenger.of(context).showSnackBar(

                  SnackBar(

                    backgroundColor: Colors.green,

                    content: Text(
                      "✅ Cita reservada con ${medico.nombre}",
                    ),

                    duration: const Duration(seconds: 2),

                  ),

                );

              },

            ),
          ],
        ),
      ),
    );
  }
}