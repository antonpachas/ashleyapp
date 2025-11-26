import 'package:flutter/material.dart';

class AdultSocialMediaPage extends StatelessWidget {
  const AdultSocialMediaPage({super.key});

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
                        'Redes Sociales y Marketing',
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
                        icon: '📱',
                        title: '¿Qué es el Marketing Digital?',
                        content: [
                          'Es el uso de canales digitales para promocionar productos o servicios.',
                          'Incluye redes sociales, email, SEO, publicidad online y más.',
                          'Permite llegar a audiencias específicas de manera más efectiva que el marketing tradicional.',
                        ],
                        color: const Color(0xFFE91E63),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '📸',
                        title: 'Plataformas Principales',
                        content: [
                          'Facebook: Ideal para negocios locales y comunidades.',
                          'Instagram: Perfecto para productos visuales y marcas de estilo de vida.',
                          'LinkedIn: Enfocado en networking profesional y B2B.',
                          'Twitter: Para noticias, tendencias y comunicación directa.',
                          'TikTok: Creciente en popularidad, especialmente para audiencias jóvenes.',
                        ],
                        color: const Color(0xFF9C27B0),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '📊',
                        title: 'Estrategias de Contenido',
                        content: [
                          'Publica contenido de valor regularmente para mantener a tu audiencia interesada.',
                          'Usa imágenes y videos de alta calidad.',
                          'Cuenta historias que conecten emocionalmente con tu audiencia.',
                          'Interactúa con comentarios y mensajes de forma rápida.',
                          'Crea contenido educativo que posicione tu marca como experta.',
                        ],
                        color: const Color(0xFF673AB7),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '🎯',
                        title: 'Publicidad en Redes Sociales',
                        content: [
                          'Facebook Ads: Segmentación avanzada por demografía e intereses.',
                          'Instagram Ads: Integrado con Facebook, ideal para productos visuales.',
                          'LinkedIn Ads: Perfecto para servicios profesionales y B2B.',
                          'Google Ads: Aparece en búsquedas y sitios web asociados.',
                          'Define un presupuesto claro y prueba diferentes formatos de anuncios.',
                        ],
                        color: const Color(0xFFE91E63),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '📈',
                        title: 'Métricas y Análisis',
                        content: [
                          'Alcance: Cuántas personas vieron tu contenido.',
                          'Engagement: Likes, comentarios, compartidos.',
                          'Conversiones: Acciones que los usuarios realizan (compras, registros).',
                          'ROI (Retorno de Inversión): Qué tan rentable es tu marketing.',
                          'Usa herramientas como Google Analytics y las métricas nativas de cada plataforma.',
                        ],
                        color: const Color(0xFF9C27B0),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '💡',
                        title: 'Mejores Prácticas',
                        content: [
                          'Sé auténtico y muestra la personalidad de tu marca.',
                          'Mantén una voz y estilo consistentes en todas las plataformas.',
                          'Publica en los horarios cuando tu audiencia está más activa.',
                          'Usa hashtags relevantes pero no abuses de ellos.',
                          'Colabora con influencers o creadores de contenido cuando sea apropiado.',
                        ],
                        color: const Color(0xFF673AB7),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '🛡️',
                        title: 'Gestión de Reputación Online',
                        content: [
                          'Monitorea menciones de tu marca en redes sociales.',
                          'Responde a comentarios negativos de forma profesional y constructiva.',
                          'Construye una comunidad positiva alrededor de tu marca.',
                          'Mantén la transparencia y honestidad en todas tus comunicaciones.',
                          'La reputación online puede hacer o deshacer un negocio.',
                        ],
                        color: const Color(0xFFE91E63),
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
