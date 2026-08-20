import 'package:flutter/material.dart';
import 'screens/citas_medicas_screen.dart';
import 'screens/cotizador_screen.dart';
import 'screens/encuesta_screen.dart';
import 'screens/propinas_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Reto Flutter',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      initialRoute: HomeScreen.routeName,
      routes: {
        HomeScreen.routeName: (context) => const HomeScreen(),
        CitasMedicasScreen.routeName: (context) => const CitasMedicasScreen(),
        CotizadorScreen.routeName: (context) => const CotizadorScreen(),
        EncuestaScreen.routeName: (context) => const EncuestaScreen(),
        PropinasScreen.routeName: (context) => const PropinasScreen(),
      },
    );
  }
}

class HomeScreen extends StatelessWidget {
  static const routeName = '/';

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu de Screens'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _ScreenTile(
            title: 'Citas Medicas',
            subtitle: 'Agendar una cita mdica',
            icon: Icons.medical_services,
            routeName: CitasMedicasScreen.routeName,
          ),
          _ScreenTile(
            title: 'Cotizador',
            subtitle: 'Calcular envio y costos',
            icon: Icons.request_quote,
            routeName: CotizadorScreen.routeName,
          ),
          _ScreenTile(
            title: 'Encuesta',
            subtitle: 'Responder encuesta de satisfaccion',
            icon: Icons.poll,
            routeName: EncuestaScreen.routeName,
          ),
          _ScreenTile(
            title: 'Propinas',
            subtitle: 'Calcular propina y dividir cuenta',
            icon: Icons.attach_money,
            routeName: PropinasScreen.routeName,
          ),
        ],
      ),
    );
  }
}

class _ScreenTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final String routeName;

  const _ScreenTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.routeName,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          Navigator.pushNamed(context, routeName);
        },
      ),
    );
  }
}
