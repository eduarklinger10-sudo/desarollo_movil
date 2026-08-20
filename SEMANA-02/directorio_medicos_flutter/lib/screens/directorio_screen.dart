import 'package:flutter/material.dart';
import '../models/medico.dart';
import 'detalle_medico_screen.dart';

class DirectorioScreen extends StatelessWidget {
  const DirectorioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Lista de médicos
    final List<Medico> medicos = [
      Medico(
        id: '1',
        nombre: 'Carlos Pérez',
        especialidad: 'Cardiología',
        anosExperiencia: 15,
        precioConsulta: 120000,
        disponibleHoy: true,
      ),
      Medico(
        id: '2',
        nombre: 'Ana Gómez',
        especialidad: 'Pediatría',
        anosExperiencia: 8,
        precioConsulta: 90000,
        disponibleHoy: false,
      ),
      Medico(
        id: '3',
        nombre: 'Luis Martínez',
        especialidad: 'Dermatología',
        anosExperiencia: 12,
        precioConsulta: 110000,
        disponibleHoy: true,
      ),
      Medico(
        id: '4',
        nombre: 'María Torres',
        especialidad: 'Neurología',
        anosExperiencia: 20,
        precioConsulta: 180000,
        disponibleHoy: true,
      ),
      Medico(
        id: '5',
        nombre: 'Jorge Ramírez',
        especialidad: 'Ortopedia',
        anosExperiencia: 10,
        precioConsulta: 100000,
        disponibleHoy: false,
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.grey[200],

      appBar: AppBar(
        title: const Text(
          "Directorio de Médicos",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.red.shade700,
        foregroundColor: Colors.white,
        elevation: 6,
      ),

      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 10),
        itemCount: medicos.length,
        itemBuilder: (context, index) {
          final medico = medicos[index];

          return Card(
            elevation: 8,
            shadowColor: Colors.black38,
            color: Colors.white,
            margin: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 8,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
              side: BorderSide(
                color: Colors.red.shade200,
                width: 1.5,
              ),
            ),

            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 10,
              ),

              leading: CircleAvatar(
                radius: 28,
                backgroundColor: Colors.red.shade700,
                child: const Icon(
                  Icons.medical_services,
                  color: Colors.white,
                  size: 28,
                ),
              ),

              title: Text(
                medico.nombre,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),

              subtitle: Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  medico.especialidad,
                  style: TextStyle(
                    color: Colors.grey[700],
                    fontSize: 14,
                  ),
                ),
              ),

              trailing: Icon(
                Icons.arrow_forward_ios,
                color: Colors.red.shade700,
              ),

              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetalleMedicoScreen(
                      medico: medico,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}