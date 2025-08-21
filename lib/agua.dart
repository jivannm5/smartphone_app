import 'package:flutter/material.dart';

class WaterScreen extends StatefulWidget {
  final double vasosIniciales;

  const WaterScreen({super.key, required this.vasosIniciales});

  @override
  _WaterScreenState createState() => _WaterScreenState();
}

class _WaterScreenState extends State<WaterScreen> {
  late double vasos;

  @override
  void initState() {
    super.initState();
    vasos = widget.vasosIniciales;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Registrar agua'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Vasos de agua tomados:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Text(
              vasos.toInt().toString(),
              style: TextStyle(fontSize: 48, color: Colors.blue[800]),
            ),
            SizedBox(height: 40),
            Slider(
              value: vasos,
              min: 0,
              max: 10, // permite más vasos que la meta
              divisions: 10,
              label: vasos.toInt().toString(),
              activeColor: Colors.blue,
              onChanged: (value) {
                setState(() {
                  vasos = value;
                });
              },
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, vasos); // devuelve el valor al regresar
              },
              style: ElevatedButton.styleFrom(),
              child: Text('Guardar'),
            ),
          ],
        ),
      ),
    );
  }
}
