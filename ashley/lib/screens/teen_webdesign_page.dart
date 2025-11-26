import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

class TeenWebDesignPage extends StatelessWidget {
  const TeenWebDesignPage({super.key});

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
                        localizations.translate('web_design_title'),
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
                        title: localizations.translate('what_is_web_design'),
                        content: [
                          localizations.translate('web_design_content_1'),
                          localizations.translate('web_design_content_2'),
                          localizations.translate('web_design_content_3'),
                        ],
                        color: const Color(0xFFE91E63),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '🖼️',
                        title: localizations.translate('design_elements'),
                        content: [
                          localizations.translate('elements_content_1'),
                          localizations.translate('elements_content_2'),
                          localizations.translate('elements_content_3'),
                          localizations.translate('elements_content_4'),
                          localizations.translate('elements_content_5'),
                        ],
                        color: const Color(0xFF9C27B0),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '💻',
                        title: localizations.translate('languages_tools'),
                        content: [
                          localizations.translate('tools_content_1'),
                          localizations.translate('tools_content_2'),
                          localizations.translate('tools_content_3'),
                          localizations.translate('tools_content_4'),
                          localizations.translate('tools_content_5'),
                        ],
                        color: const Color(0xFF673AB7),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '📱',
                        title: localizations.translate('responsive_design'),
                        content: [
                          localizations.translate('responsive_content_1'),
                          localizations.translate('responsive_content_2'),
                          localizations.translate('responsive_content_3'),
                          localizations.translate('responsive_content_4'),
                        ],
                        color: const Color(0xFFE91E63),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '✨',
                        title: localizations.translate('design_principles'),
                        content: [
                          localizations.translate('principles_content_1'),
                          localizations.translate('principles_content_2'),
                          localizations.translate('principles_content_3'),
                          localizations.translate('principles_content_4'),
                          localizations.translate('principles_content_5'),
                        ],
                        color: const Color(0xFF9C27B0),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '🚀',
                        title: localizations.translate('how_to_start_design'),
                        content: [
                          localizations.translate('start_design_1'),
                          localizations.translate('start_design_2'),
                          localizations.translate('start_design_3'),
                          localizations.translate('start_design_4'),
                          localizations.translate('start_design_5'),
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
