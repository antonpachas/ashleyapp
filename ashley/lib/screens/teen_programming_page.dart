import 'package:flutter/material.dart';

class TeenProgrammingPage extends StatelessWidget {
  const TeenProgrammingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF2196F3), Color(0xFF03A9F4), Color(0xFF00BCD4)],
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
                        'Programación Básica',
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
                        icon: '💻',
                        title: '¿Qué es la Programación?',
                        content: [
                          'La programación es el proceso de crear instrucciones que le dicen a una computadora qué hacer.',
                          'Los programadores escriben código usando lenguajes especiales como Python, JavaScript, Java, etc.',
                          'Es como darle recetas a una computadora para que pueda resolver problemas y crear aplicaciones.',
                        ],
                        color: const Color(0xFF2196F3),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '🔤',
                        title: 'Lenguajes de Programación',
                        content: [
                          'Python: Ideal para principiantes, fácil de leer y aprender.',
                          'JavaScript: Usado para crear sitios web interactivos.',
                          'Java: Muy popular para aplicaciones móviles Android.',
                          'C++: Potente para videojuegos y software de alto rendimiento.',
                          'Cada lenguaje tiene su propósito y fortalezas específicas.',
                        ],
                        color: const Color(0xFF03A9F4),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '🧩',
                        title: 'Conceptos Básicos',
                        content: [
                          'Variables: Almacenan información (números, texto, etc.).',
                          'Funciones: Bloques de código que realizan tareas específicas.',
                          'Condicionales: Permiten tomar decisiones (si... entonces...).',
                          'Bucles: Repiten acciones múltiples veces.',
                          'Estos son los fundamentos de cualquier programa.',
                        ],
                        color: const Color(0xFF00BCD4),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '🚀',
                        title: '¿Por qué Aprender a Programar?',
                        content: [
                          'Desarrolla tu pensamiento lógico y resolución de problemas.',
                          'Abre muchas oportunidades laborales en el futuro.',
                          'Te permite crear tus propias aplicaciones y proyectos.',
                          'Es una habilidad muy valorada en el mundo actual.',
                          'Puedes automatizar tareas y hacer tu vida más eficiente.',
                        ],
                        color: const Color(0xFF4CAF50),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '📚',
                        title: 'Cómo Empezar',
                        content: [
                          '1. Elige un lenguaje (Python es excelente para principiantes).',
                          '2. Encuentra tutoriales online gratuitos.',
                          '3. Practica todos los días, aunque sea 30 minutos.',
                          '4. Construye proyectos pequeños para aplicar lo aprendido.',
                          '5. Únete a comunidades de programadores para aprender más.',
                        ],
                        color: const Color(0xFF9C27B0),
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
          ...content.map(
            (item) => Padding(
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
            ),
          ),
        ],
      ),
    );
  }
}
