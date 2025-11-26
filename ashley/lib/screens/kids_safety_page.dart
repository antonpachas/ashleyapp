import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

class KidsSafetyPage extends StatelessWidget {
  const KidsSafetyPage({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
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
              // Header con botón de regreso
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
                    Expanded(
                      child: Text(
                        localizations.translate('learn_safety'),
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          shadows: [
                            Shadow(
                              color: Colors.black.withOpacity(0.3),
                              offset: const Offset(2, 2),
                              blurRadius: 4,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Contenido con scroll
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      // Título principal
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 15,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            const Text(
                              '🛡️',
                              style: TextStyle(fontSize: 60),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              localizations.translate('your_safety_important'),
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFE91E63),
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 10),
                            Text(
                              localizations.translate('learn_protect_help'),
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey[600],
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Sección: Bullying
                      _buildSafetyCard(
                        icon: '🚫',
                        title: localizations.translate('what_is_bullying'),
                        content: [
                          localizations.translate('bullying_content_1'),
                          localizations.translate('bullying_content_2'),
                          localizations.translate('bullying_content_3'),
                        ],
                        color: const Color(0xFFE91E63),
                      ),

                      const SizedBox(height: 20),

                      // Sección: Ciberbullying
                      _buildSafetyCard(
                        icon: '💻',
                        title: localizations.translate('cyberbullying_title'),
                        content: [
                          localizations.translate('cyberbullying_content_1'),
                          localizations.translate('cyberbullying_content_2'),
                          localizations.translate('cyberbullying_content_3'),
                          localizations.translate('cyberbullying_content_4'),
                        ],
                        color: const Color(0xFF9C27B0),
                      ),

                      const SizedBox(height: 20),

                      // Sección: Acoso
                      _buildSafetyCard(
                        icon: '⚠️',
                        title: localizations.translate('harassment_title'),
                        content: [
                          localizations.translate('harassment_content_1'),
                          localizations.translate('harassment_content_2'),
                          localizations.translate('harassment_content_3'),
                          localizations.translate('harassment_content_4'),
                        ],
                        color: const Color(0xFF673AB7),
                      ),

                      const SizedBox(height: 20),

                      // Sección: Qué hacer
                      _buildSafetyCard(
                        icon: '✅',
                        title: localizations.translate('what_to_do_title'),
                        content: [
                          localizations.translate('what_to_do_1'),
                          localizations.translate('what_to_do_2'),
                          localizations.translate('what_to_do_3'),
                          localizations.translate('what_to_do_4'),
                          localizations.translate('what_to_do_5'),
                        ],
                        color: const Color(0xFF4CAF50),
                      ),

                      const SizedBox(height: 20),

                      // Sección: Adultos de confianza
                      _buildSafetyCard(
                        icon: '👨‍👩‍👧',
                        title: localizations.translate('trusted_adults_title'),
                        content: [
                          localizations.translate('trusted_adults_1'),
                          localizations.translate('trusted_adults_2'),
                          localizations.translate('trusted_adults_3'),
                          localizations.translate('trusted_adults_4'),
                          localizations.translate('trusted_adults_5'),
                        ],
                        color: const Color(0xFF2196F3),
                      ),

                      const SizedBox(height: 20),

                      // Mensaje final
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF4CAF50), Color(0xFF8BC34A)],
                          ),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.green.withOpacity(0.3),
                              blurRadius: 15,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            const Text(
                              '💚',
                              style: TextStyle(fontSize: 50),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              localizations.translate('remember_title'),
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              localizations.translate('remember_message'),
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white.withOpacity(0.9),
                                fontWeight: FontWeight.w500,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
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

  Widget _buildSafetyCard({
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
        border: Border.all(
          color: color.withOpacity(0.3),
          width: 2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                icon,
                style: const TextStyle(fontSize: 40),
              ),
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
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(top: 6, right: 10),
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
                          height: 1.5,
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
