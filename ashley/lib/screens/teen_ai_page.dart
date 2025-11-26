import 'package:flutter/material.dart';

class TeenAIPage extends StatelessWidget {
  const TeenAIPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFFF9800), Color(0xFFFF5722), Color(0xFFE91E63)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: const Icon(
                          Icons.arrow_back,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                    ),
                    const SizedBox(width: 20),
                    const Expanded(
                      child: Text(
                        'Inteligencia Artificial',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Contenido
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      _buildSection(
                        icon: '🤖',
                        title: '¿Qué es la Inteligencia Artificial?',
                        content: [
                          'La IA es la capacidad de las máquinas de imitar funciones humanas como aprender y razonar.',
                          'Permite que las computadoras realicen tareas que normalmente requieren inteligencia humana.',
                          'Está presente en asistentes virtuales, reconocimiento facial, recomendaciones de videos, etc.',
                        ],
                        color: const Color(0xFFFF9800),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '🧠',
                        title: 'Tipos de IA',
                        content: [
                          'Machine Learning: Sistemas que aprenden de datos sin programación explícita.',
                          'Deep Learning: Redes neuronales que imitan el cerebro humano.',
                          'Procesamiento de Lenguaje Natural: Permite que las máquinas entiendan el lenguaje humano.',
                          'Visión por Computadora: Capacidad de reconocer y analizar imágenes.',
                          'Cada tipo tiene aplicaciones específicas en diferentes áreas.',
                        ],
                        color: const Color(0xFFFF5722),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '📱',
                        title: 'IA en la Vida Cotidiana',
                        content: [
                          'Asistentes virtuales: Siri, Alexa, Google Assistant.',
                          'Recomendaciones: Netflix, Spotify, YouTube sugieren contenido.',
                          'Traducción automática: Google Translate, DeepL.',
                          'Reconocimiento facial: Desbloqueo de teléfonos, seguridad.',
                          'Chatbots: Atención al cliente automatizada en sitios web.',
                        ],
                        color: const Color(0xFFE91E63),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '🔬',
                        title: 'Aplicaciones de la IA',
                        content: [
                          'Medicina: Diagnóstico de enfermedades, análisis de imágenes médicas.',
                          'Transporte: Vehículos autónomos, optimización de rutas.',
                          'Educación: Plataformas de aprendizaje personalizado.',
                          'Entretenimiento: Generación de música, arte y videojuegos.',
                          'Negocios: Análisis de datos, predicción de tendencias.',
                        ],
                        color: const Color(0xFFFF9800),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '⚖️',
                        title: 'Ética y Responsabilidad',
                        content: [
                          'La IA debe usarse de manera responsable y ética.',
                          'Es importante considerar el sesgo en los datos de entrenamiento.',
                          'La privacidad de datos es crucial al desarrollar sistemas de IA.',
                          'Debemos pensar en el impacto social y laboral de la automatización.',
                          'La transparencia en cómo funcionan los algoritmos es importante.',
                        ],
                        color: const Color(0xFFFF5722),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '🎓',
                        title: 'Cómo Aprender sobre IA',
                        content: [
                          '1. Comienza con conceptos básicos de programación (Python es ideal).',
                          '2. Aprende sobre Machine Learning con cursos online gratuitos.',
                          '3. Experimenta con herramientas como TensorFlow o PyTorch.',
                          '4. Participa en proyectos de código abierto relacionados con IA.',
                          '5. Mantente actualizado leyendo artículos y siguiendo a expertos en el campo.',
                        ],
                        color: const Color(0xFFE91E63),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '🚀',
                        title: 'El Futuro de la IA',
                        content: [
                          'La IA continuará transformando muchas industrias.',
                          'Creará nuevas oportunidades laborales y cambiará otras.',
                          'Será cada vez más accesible para desarrolladores y usuarios.',
                          'Tendrá un papel importante en resolver problemas globales.',
                          'Es un campo en constante evolución con mucho potencial.',
                        ],
                        color: const Color(0xFFFF9800),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSection({
    required String icon,
    required String title,
    required List<String> content,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.2),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(icon, style: const TextStyle(fontSize: 40)),
              const SizedBox(width: 15),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          ...content.map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(top: 6, right: 12),
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        item,
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.grey[700],
                          height: 1.6,
                        ),
                      ),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}
