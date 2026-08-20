import 'package:flutter/material.dart';

void main() {
  runApp(const MiCalculadoraApp());
}

class MiCalculadoraApp extends StatelessWidget {
  const MiCalculadoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora de UI Flutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const PantallaCalculadora(),
    );
  }
}

class PantallaCalculadora extends StatefulWidget {
  const PantallaCalculadora({super.key});

  @override
  State<PantallaCalculadora> createState() => _PantallaCalculadoraState();
}

class _PantallaCalculadoraState extends State<PantallaCalculadora> {
  final TextEditingController _num1Controller = TextEditingController();
  final TextEditingController _num2Controller = TextEditingController();

  String _resultado = "0.0";
  bool _huboError = false;

  void _realizarSuma() {
    final t1 = _num1Controller.text.trim();
    final t2 = _num2Controller.text.trim();

    if (t1.isEmpty || t2.isEmpty) {
      setState(() {
        _resultado = "Por favor ingresa ambos números";
        _huboError = true;
      });
      return;
    }

    final double? n1 = double.tryParse(t1);
    final double? n2 = double.tryParse(t2);

    if (n1 == null || n2 == null) {
      setState(() {
        _resultado = "Valores numéricos inválidos";
        _huboError = true;
      });
      return;
    }

    setState(() {
      _resultado = "${n1 + n2}";
      _huboError = false;
    });
  }

  void _limpiar() {
    _num1Controller.clear();
    _num2Controller.clear();
    setState(() {
      _resultado = "0.0";
      _huboError = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Anatomía de mi Calculadora'),
        backgroundColor: const Color.fromARGB(255, 228, 65, 65),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Inicio"),
          BottomNavigationBarItem(icon: Icon(Icons.calculate), label: "Calculadora"),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Ajustes")
        ],
        
      ) ,


      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              elevation: 8,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 28,
                      backgroundColor: Colors.indigoAccent,
                      child: Icon(Icons.calculate, color: Colors.white, size: 30) 
                      

                    ),
                    const SizedBox(width: 16),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Suma Interactiva', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
                        Text('Aprende la anatomía de widgets', style: TextStyle(color: Colors.grey, fontSize: 12)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            TextField(
              controller: _num1Controller,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: 'Primer Número',
                hintText: 'Ej. 15.4',
                prefixIcon: const Icon(Icons.looks_one, color: Colors.indigo),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: _num2Controller,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: 'Segundo Número',
                hintText: 'Ej. 10.6',
                prefixIcon: const Icon(Icons.looks_two, color: Colors.indigo),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _realizarSuma,
                    icon: const Icon(Icons.add),
                    label: const Text('CALCULAR SUMA'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                IconButton(
                  onPressed: _limpiar,
                  icon: const Icon(Icons.refresh),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.grey[300],
                    padding: const EdgeInsets.all(14),
                  ),
                )
              ],
            ),
            const SizedBox(height: 24),

            Card(
              elevation: 10.0,
              color: _huboError ? Colors.red[50] : Colors.indigo[50],
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(32),
                side: BorderSide(color: _huboError ? Colors.red : Colors.indigo, width: 1.5),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    Text(
                      _huboError ? '⚠️ ATENCIÓN' : 'RESULTADO FINAL',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: _huboError ? Colors.red : Colors.indigo,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _resultado,
                      style: TextStyle(
                        fontSize: _huboError ? 14 : 28,
                        fontWeight: FontWeight.bold,
                        color: _huboError ? Colors.red[800] : Colors.indigo[900],
                      ),
                      textAlign: TextAlign.center,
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