import 'package:flutter/material.dart';

class DuermeBienScreen extends StatelessWidget {
  const DuermeBienScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Duerme Bien'),
        backgroundColor: Colors.deepPurple[400],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Beneficios de dormir bien:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              '- Mejora la memoria y concentración:\n Dormir bien ayuda a procesar y consolidar la información aprendida.\n\n'
              '- Regula el estado de ánimo:\n Un sueño adecuado reduce estrés, ansiedad y riesgo de depresión.\n\n'
              '- Fortalece el sistema inmunológico:\n Durante el sueño, el cuerpo produce células y anticuerpos que combaten enfermedades.\n\n'
              '- Salud cardiovascular:\n Dormir correctamente regula la presión arterial y protege el corazón.\n\n'
              '- Control de peso:\n La falta de sueño afecta hormonas que regulan el apetito, favoreciendo el aumento de peso.\n\n'
              '- Recuperación muscular:\n El sueño profundo permite reparar músculos y tejidos después del ejercicio.\n\n'
              '- Salud mental:\n Dormir lo suficiente mejora el bienestar psicológico y reduce irritabilidad.\n\n'
              '- Longevidad:\n Mantener hábitos de sueño saludables puede aumentar la esperanza de vida.',
              style: TextStyle(fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}
