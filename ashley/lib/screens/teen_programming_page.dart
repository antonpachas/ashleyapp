import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

class TeenProgrammingPage extends StatelessWidget {
  const TeenProgrammingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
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
                    Expanded(
                      child: Text(
                        localizations.translate('programming_basic'),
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
                        title: localizations.translate('what_is_programming'),
                        content: [
                          localizations.translate('programming_content_1'),
                          localizations.translate('programming_content_2'),
                          localizations.translate('programming_content_3'),
                        ],
                        color: const Color(0xFF2196F3),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '🔤',
                        title: localizations.translate('programming_languages'),
                        content: [
                          localizations.translate('languages_content_1'),
                          localizations.translate('languages_content_2'),
                          localizations.translate('languages_content_3'),
                          localizations.translate('languages_content_4'),
                          localizations.translate('languages_content_5'),
                        ],
                        color: const Color(0xFF03A9F4),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '🧩',
                        title: localizations.translate('basic_concepts'),
                        content: [
                          localizations.translate('concepts_content_1'),
                          localizations.translate('concepts_content_2'),
                          localizations.translate('concepts_content_3'),
                          localizations.translate('concepts_content_4'),
                          localizations.translate('concepts_content_5'),
                        ],
                        color: const Color(0xFF00BCD4),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '🚀',
                        title: localizations.translate('why_learn_programming'),
                        content: [
                          localizations.translate('why_programming_1'),
                          localizations.translate('why_programming_2'),
                          localizations.translate('why_programming_3'),
                          localizations.translate('why_programming_4'),
                          localizations.translate('why_programming_5'),
                        ],
                        color: const Color(0xFF4CAF50),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '📚',
                        title: localizations.translate(
                          'how_to_start_programming',
                        ),
                        content: [
                          localizations.translate('start_programming_1'),
                          localizations.translate('start_programming_2'),
                          localizations.translate('start_programming_3'),
                          localizations.translate('start_programming_4'),
                          localizations.translate('start_programming_5'),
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
