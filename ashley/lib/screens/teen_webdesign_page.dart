import 'package:flutter/material.dart';

class TeenWebDesignPage extends StatelessWidget {
  const TeenWebDesignPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFE91E63), Color(0xFF9C27B0), Color(0xFF673AB7)],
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
                        'Diseño Web',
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
                        icon: '🎨',
                        title: '¿Qué es el Diseño Web?',
                        content: [
                          'El diseño web es el proceso de crear la apariencia visual y la experiencia de usuario de un sitio web.',
                          'Combina creatividad con funcionalidad para hacer sitios atractivos y fáciles de usar.',
                          'Incluye colores, tipografías, imágenes, layout y navegación.',
                        ],
                        color: const Color(0xFFE91E63),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '🖼️',
                        title: 'Elementos del Diseño',
                        content: [
                          'Layout: La estructura y organización de los elementos en la página.',
                          'Colores: Crean la identidad visual y transmiten emociones.',
                          'Tipografía: La elección de fuentes afecta la legibilidad y el estilo.',
                          'Imágenes: Ilustraciones, fotos y gráficos que complementan el contenido.',
                          'Espaciado: El espacio entre elementos mejora la claridad visual.',
                        ],
                        color: const Color(0xFF9C27B0),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '💻',
                        title: 'Lenguajes y Herramientas',
                        content: [
                          'HTML: La estructura básica de una página web.',
                          'CSS: Controla el estilo visual (colores, tamaños, posiciones).',
                          'JavaScript: Añade interactividad y funcionalidades dinámicas.',
                          'Figma/Adobe XD: Herramientas para diseñar prototipos visuales.',
                          'WordPress: Plataforma popular para crear sitios sin programar mucho.',
                        ],
                        color: const Color(0xFF673AB7),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '📱',
                        title: 'Diseño Responsive',
                        content: [
                          'Los sitios deben verse bien en computadoras, tablets y móviles.',
                          'El diseño responsive se adapta automáticamente al tamaño de pantalla.',
                          'Es esencial porque la mayoría de usuarios navegan desde sus teléfonos.',
                          'Usa técnicas como flexbox y grid para crear layouts flexibles.',
                        ],
                        color: const Color(0xFFE91E63),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '✨',
                        title: 'Principios de Buen Diseño',
                        content: [
                          'Simplicidad: Menos es más, evita sobrecargar la página.',
                          'Consistencia: Usa los mismos estilos en toda la página.',
                          'Jerarquía visual: Destaca lo más importante con tamaño y color.',
                          'Navegación clara: Los usuarios deben saber dónde están y cómo moverse.',
                          'Velocidad: Un sitio rápido mejora la experiencia del usuario.',
                        ],
                        color: const Color(0xFF9C27B0),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '🚀',
                        title: 'Cómo Empezar',
                        content: [
                          '1. Aprende HTML y CSS básicos (hay muchos tutoriales gratuitos).',
                          '2. Practica creando páginas simples desde cero.',
                          '3. Estudia sitios web que te gusten y analiza su diseño.',
                          '4. Usa herramientas como CodePen para experimentar.',
                          '5. Construye un portafolio con tus proyectos para mostrar tu trabajo.',
                        ],
                        color: const Color(0xFF673AB7),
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
