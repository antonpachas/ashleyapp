import 'package:flutter/material.dart';

class AdultCloudComputingPage extends StatelessWidget {
  const AdultCloudComputingPage({super.key});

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
                        'Computación en la Nube',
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
                        icon: '☁️',
                        title: '¿Qué es la Computación en la Nube?',
                        content: [
                          'Es el acceso a servicios informáticos (almacenamiento, procesamiento, software) a través de internet.',
                          'En lugar de tener servidores físicos, usas servicios remotos gestionados por proveedores.',
                          'Permite acceder a tus datos y aplicaciones desde cualquier dispositivo con internet.',
                        ],
                        color: const Color(0xFFFF9800),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '💾',
                        title: 'Servicios de Almacenamiento',
                        content: [
                          'Google Drive: 15GB gratis, integración con Google Workspace.',
                          'Dropbox: Sincronización fácil, ideal para compartir archivos.',
                          'OneDrive: Integrado con Microsoft Office, 5GB gratis.',
                          'iCloud: Para usuarios de Apple, sincronización automática.',
                          'Amazon S3: Para empresas que necesitan almacenamiento masivo.',
                        ],
                        color: const Color(0xFFFF5722),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '🖥️',
                        title: 'Tipos de Servicios en la Nube',
                        content: [
                          'SaaS (Software as a Service): Aplicaciones completas como Gmail, Office 365.',
                          'PaaS (Platform as a Service): Plataformas para desarrollar aplicaciones.',
                          'IaaS (Infrastructure as a Service): Infraestructura completa (servidores, almacenamiento).',
                          'Cada tipo se adapta a diferentes necesidades empresariales.',
                        ],
                        color: const Color(0xFFE91E63),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '🔒',
                        title: 'Seguridad en la Nube',
                        content: [
                          'Los proveedores de nube invierten mucho en seguridad física y digital.',
                          'Usa autenticación de dos factores para proteger tus cuentas.',
                          'Encripta archivos sensibles antes de subirlos a la nube.',
                          'Revisa regularmente los permisos de acceso a tus archivos compartidos.',
                          'Lee las políticas de privacidad de los servicios que uses.',
                        ],
                        color: const Color(0xFFFF9800),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '💰',
                        title: 'Ventajas de la Nube',
                        content: [
                          'Accesibilidad: Accede desde cualquier lugar con internet.',
                          'Escalabilidad: Aumenta o reduce recursos según necesites.',
                          'Ahorro de costos: No necesitas comprar y mantener servidores físicos.',
                          'Backup automático: Tus datos están respaldados automáticamente.',
                          'Colaboración: Múltiples personas pueden trabajar en los mismos archivos.',
                        ],
                        color: const Color(0xFFFF5722),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '🏢',
                        title: 'Principales Proveedores',
                        content: [
                          'Amazon Web Services (AWS): El más grande y completo.',
                          'Microsoft Azure: Excelente integración con productos Microsoft.',
                          'Google Cloud Platform: Fuerte en análisis de datos y machine learning.',
                          'Cada uno tiene sus fortalezas según tus necesidades específicas.',
                        ],
                        color: const Color(0xFFE91E63),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '📋',
                        title: 'Cuándo Usar la Nube',
                        content: [
                          'Para respaldos automáticos de tus archivos importantes.',
                          'Cuando necesitas acceder a tus archivos desde múltiples dispositivos.',
                          'Para colaborar en tiempo real con equipos de trabajo.',
                          'Si quieres evitar el mantenimiento de servidores físicos.',
                          'Para escalar rápidamente según crezcan tus necesidades.',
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
