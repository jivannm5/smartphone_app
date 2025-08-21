//celular

import 'package:flutter/material.dart';
import 'agua.dart'; // importar la pantalla de agua
import 'frutas.dart'; // importar la pantalla de comer
import 'ejercicio.dart'; // importar la pantalla de ejercicio
import 'dormir.dart'; // importar la pantalla de dormir

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App de salud',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Salud'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  double vasosTomados = 3; // valor inicial
  double metaVasos = 5; // meta diaria

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      appBar: AppBar(
        title: Text('Mi Salud'),
        backgroundColor: const Color.fromARGB(255, 125, 167, 223),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Tarjeta de actividad diaria
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                color: Colors.teal[100],
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Text(
                        'Actividad diaria',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Column(
                            children: [
                              Icon(
                                Icons.directions_walk,
                                size: 40,
                                color: Colors.teal[800],
                              ),
                              SizedBox(height: 5),
                              Text('7500 pasos'),
                            ],
                          ),
                          Column(
                            children: [
                              Icon(
                                Icons.local_fire_department,
                                size: 40,
                                color: Colors.orange,
                              ),
                              SizedBox(height: 5),
                              Text('300 kcal'),
                            ],
                          ),
                          Column(
                            children: [
                              Icon(
                                Icons.bedtime,
                                size: 40,
                                color: Colors.purple,
                              ),
                              SizedBox(height: 5),
                              Text('7 hrs sueño'),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),
              // Tarjeta de seguimiento de agua (interactiva)
              GestureDetector(
                onTap: () async {
                  final result = await Navigator.push<double>(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          WaterScreen(vasosIniciales: vasosTomados),
                    ),
                  );

                  if (result != null) {
                    setState(() {
                      vasosTomados = result;
                    });
                  }
                },
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  color: Colors.blue[100],
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Agua diaria',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 10),
                        LinearProgressIndicator(
                          value: vasosTomados / metaVasos,
                          backgroundColor: Colors.blue[50],
                          color: Colors.blue,
                          minHeight: 10,
                        ),
                        SizedBox(height: 10),
                        Text(
                          '${vasosTomados.toInt()}/${metaVasos.toInt()} vasos',
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              // Sección de consejos
              Text(
                'Consejos de salud',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              SizedBox(
                height: 130,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.only(left: 8, right: 8),
                  children: [
                    _tipCard(
                      context,
                      'Come frutas y verduras',
                      Icons.local_dining,
                    ),
                    _tipCard(
                      context,
                      'Haz ejercicio diario',
                      Icons.fitness_center,
                    ),
                    _tipCard(context, 'Duerme bien', Icons.bedtime),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tipCard(BuildContext context, String text, IconData icon) {
    return GestureDetector(
      onTap: () {
        if (text == 'Come frutas y verduras') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const FrutasScreen()),
          );
        } else if (text == 'Haz ejercicio diario') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const EjercicioScreen()),
          );
        } else if (text == 'Duerme bien') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const DuermeBienScreen()),
          );
        }
      },
      child: Container(
        width: 150,
        margin: EdgeInsets.only(right: 16),
        decoration: BoxDecoration(
          color: Colors.orange[100],
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 40, color: Colors.orange[800]),
              SizedBox(height: 10),
              Text(
                text,
                style: TextStyle(fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
