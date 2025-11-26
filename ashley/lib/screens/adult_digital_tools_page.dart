import 'package:flutter/material.dart';

class AdultDigitalToolsPage extends StatelessWidget {
  const AdultDigitalToolsPage({super.key});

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
                        'Herramientas Digitales',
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
                        icon: '💼',
                        title: '¿Qué son las Herramientas Digitales?',
                        content: [
                          'Son aplicaciones y software que te ayudan a ser más productivo y organizado.',
                          'Incluyen herramientas para trabajo, comunicación, organización y gestión de proyectos.',
                          'Pueden mejorar significativamente tu eficiencia en el trabajo y la vida personal.',
                        ],
                        color: const Color(0xFF2196F3),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '📊',
                        title: 'Herramientas de Productividad',
                        content: [
                          'Microsoft Office / Google Workspace: Documentos, hojas de cálculo y presentaciones.',
                          'Trello / Asana: Gestión de proyectos y tareas en equipo.',
                          'Evernote / Notion: Toma de notas y organización de información.',
                          'Slack / Microsoft Teams: Comunicación empresarial y colaboración.',
                          'Estas herramientas te permiten trabajar de manera más eficiente y organizada.',
                        ],
                        color: const Color(0xFF03A9F4),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '📅',
                        title: 'Gestión de Tiempo',
                        content: [
                          'Google Calendar: Organiza tus citas y eventos.',
                          'Todoist / Any.do: Listas de tareas y recordatorios.',
                          'RescueTime: Analiza cómo usas tu tiempo en la computadora.',
                          'Pomodoro Technique Apps: Técnica de trabajo por intervalos.',
                          'Una buena gestión del tiempo aumenta tu productividad.',
                        ],
                        color: const Color(0xFF00BCD4),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '💾',
                        title: 'Almacenamiento en la Nube',
                        content: [
                          'Google Drive: 15GB gratis, integración con Google Workspace.',
                          'Dropbox: Sincronización fácil entre dispositivos.',
                          'OneDrive: Integrado con Microsoft Office.',
                          'iCloud: Para usuarios de Apple.',
                          'El almacenamiento en la nube te permite acceder a tus archivos desde cualquier lugar.',
                        ],
                        color: const Color(0xFF4CAF50),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '🔐',
                        title: 'Herramientas de Seguridad',
                        content: [
                          'Gestores de contraseñas: LastPass, 1Password, Bitwarden.',
                          'Autenticación de dos factores (2FA): Google Authenticator, Authy.',
                          'VPN: Para navegación segura en redes públicas.',
                          'Antivirus: Protección contra malware y virus.',
                          'La seguridad digital es esencial en el mundo actual.',
                        ],
                        color: const Color(0xFF9C27B0),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '🎯',
                        title: 'Cómo Elegir las Mejores Herramientas',
                        content: [
                          'Identifica tus necesidades específicas antes de elegir.',
                          'Prueba versiones gratuitas antes de pagar por servicios premium.',
                          'Considera la facilidad de uso y la curva de aprendizaje.',
                          'Verifica la compatibilidad con tus dispositivos y sistemas operativos.',
                          'Lee reseñas y compara opciones antes de decidirte.',
                        ],
                        color: const Color(0xFF2196F3),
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
