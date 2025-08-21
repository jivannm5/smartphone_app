import 'package:flutter/material.dart';

class EjercicioScreen extends StatelessWidget {
  const EjercicioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Beneficios del ejercicio'),
        backgroundColor: Colors.red[400],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              '5 beneficios de hacer ejercicio diario:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Text(
              '1. Mejora la salud cardiovascular:\nEl ejercicio fortalece el corazón y mejora la circulación sanguínea.',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 10),
            Text(
              '2. Control de peso:\nAyuda a quemar calorías y mantener un peso saludable.',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 10),
            Text(
              '3. Fortalecimiento muscular y óseo:\nIncrementa la fuerza y la resistencia de músculos y huesos.',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 10),
            Text(
              '4. Mejora la salud mental:\nReduce estrés, ansiedad y depresión, aumentando el bienestar general.',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 10),
            Text(
              '5. Aumento de energía y resistencia:\nEl ejercicio regular mejora la vitalidad y la capacidad para realizar actividades diarias.',
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
