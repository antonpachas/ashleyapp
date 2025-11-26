import 'package:flutter/material.dart';

class TeenCybersecurityPage extends StatelessWidget {
  const TeenCybersecurityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF4CAF50), Color(0xFF8BC34A), Color(0xFFCDDC39)],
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
                        'Ciberseguridad',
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
                        icon: '🔒',
                        title: '¿Qué es la Ciberseguridad?',
                        content: [
                          'La ciberseguridad es la práctica de proteger sistemas, redes y programas de ataques digitales.',
                          'Incluye proteger tu información personal, contraseñas, datos bancarios y dispositivos.',
                          'Es esencial en un mundo cada vez más conectado digitalmente.',
                        ],
                        color: const Color(0xFF4CAF50),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '⚠️',
                        title: 'Amenazas Comunes',
                        content: [
                          'Phishing: Emails falsos que intentan robar tu información.',
                          'Malware: Software malicioso que daña tu dispositivo.',
                          'Ataques de contraseña: Intentos de adivinar o robar tus claves.',
                          'Redes WiFi públicas: Pueden ser inseguras y exponer tus datos.',
                          'Siempre verifica la fuente antes de hacer clic en enlaces.',
                        ],
                        color: const Color(0xFF8BC34A),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '🛡️',
                        title: 'Cómo Protegerte',
                        content: [
                          'Usa contraseñas fuertes: Mínimo 12 caracteres con letras, números y símbolos.',
                          'Activa la autenticación de dos factores (2FA) cuando sea posible.',
                          'No compartas información personal en redes sociales públicas.',
                          'Mantén actualizado tu software y sistema operativo.',
                          'Usa antivirus y firewall en tus dispositivos.',
                        ],
                        color: const Color(0xFFCDDC39),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '🔐',
                        title: 'Buenas Prácticas',
                        content: [
                          'Nunca uses la misma contraseña para múltiples cuentas.',
                          'Revisa regularmente la configuración de privacidad de tus cuentas.',
                          'No descargues archivos de fuentes desconocidas.',
                          'Cierra sesión cuando uses computadoras compartidas.',
                          'Piensa antes de publicar: lo que subes a internet puede quedarse para siempre.',
                        ],
                        color: const Color(0xFF4CAF50),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '📱',
                        title: 'Seguridad en Dispositivos Móviles',
                        content: [
                          'Activa el bloqueo de pantalla con PIN, patrón o huella.',
                          'Solo descarga apps de tiendas oficiales (Google Play, App Store).',
                          'Revisa los permisos que solicitan las aplicaciones.',
                          'No conectes tu teléfono a cargadores públicos desconocidos.',
                          'Haz copias de seguridad regulares de tus datos importantes.',
                        ],
                        color: const Color(0xFF8BC34A),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '🌐',
                        title: 'Navegación Segura',
                        content: [
                          'Busca el candado 🔒 en la barra de direcciones (HTTPS).',
                          'No ingreses información personal en sitios sin HTTPS.',
                          'Usa modo incógnito cuando uses computadoras públicas.',
                          'Elimina cookies y datos de navegación regularmente.',
                          'Ten cuidado con las ofertas "demasiado buenas para ser verdad".',
                        ],
                        color: const Color(0xFFCDDC39),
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
