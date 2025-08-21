import 'package:flutter/material.dart';

class FrutasScreen extends StatelessWidget {
  const FrutasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green[50],
      appBar: AppBar(
        title: const Text('Come frutas y verduras'),
        backgroundColor: Colors.green[400],
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Come frutas y verduras',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            SizedBox(height: 16),
            Text(
              'Recomendaciones:',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 12),
            Text(
              '- Prevención de enfermedades:\nConsumir frutas y verduras reduce el riesgo de enfermedades cardíacas y diabetes.\n\n'
              '- Salud digestiva:\nLa fibra ayuda a mantener un sistema digestivo saludable.\n\n'
              '- Salud cardiovascular:\nAntioxidantes y nutrientes reducen presión arterial y colesterol.\n\n'
              '- Control de peso:\nBajas en calorías y ricas en fibra ayudan a mantener un peso saludable.\n\n'
              '- Mejora de la salud mental:\nPueden impactar positivamente la salud mental.\n\n'
              '- Crecimiento y desarrollo:\nEsenciales para niños, aportando nutrientes necesarios.\n\n'
              '- Salud ocular:\nVitamina A y carotenoides protegen la vista.',
              style: TextStyle(
                fontSize: 16,
                color: Colors.black87,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
