import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

class TeenAIPage extends StatelessWidget {
  const TeenAIPage({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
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
                    Expanded(
                      child: Text(
                        localizations.translate('ai_title'),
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
                        title: localizations.translate('what_is_ai'),
                        content: [
                          localizations.translate('ai_content_1'),
                          localizations.translate('ai_content_2'),
                          localizations.translate('ai_content_3'),
                        ],
                        color: const Color(0xFFFF9800),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '🧠',
                        title: localizations.translate('types_of_ai'),
                        content: [
                          localizations.translate('ai_types_1'),
                          localizations.translate('ai_types_2'),
                          localizations.translate('ai_types_3'),
                          localizations.translate('ai_types_4'),
                          localizations.translate('ai_types_5'),
                        ],
                        color: const Color(0xFFFF5722),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '📱',
                        title: localizations.translate('ai_daily_life'),
                        content: [
                          localizations.translate('daily_ai_1'),
                          localizations.translate('daily_ai_2'),
                          localizations.translate('daily_ai_3'),
                          localizations.translate('daily_ai_4'),
                          localizations.translate('daily_ai_5'),
                        ],
                        color: const Color(0xFFE91E63),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '🔬',
                        title: localizations.translate('ai_applications'),
                        content: [
                          localizations.translate('applications_ai_1'),
                          localizations.translate('applications_ai_2'),
                          localizations.translate('applications_ai_3'),
                          localizations.translate('applications_ai_4'),
                          localizations.translate('applications_ai_5'),
                        ],
                        color: const Color(0xFFFF9800),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '⚖️',
                        title: localizations.translate('ai_ethics'),
                        content: [
                          localizations.translate('ethics_ai_1'),
                          localizations.translate('ethics_ai_2'),
                          localizations.translate('ethics_ai_3'),
                          localizations.translate('ethics_ai_4'),
                          localizations.translate('ethics_ai_5'),
                        ],
                        color: const Color(0xFFFF5722),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '🎓',
                        title: localizations.translate('how_to_learn_ai'),
                        content: [
                          localizations.translate('learn_ai_1'),
                          localizations.translate('learn_ai_2'),
                          localizations.translate('learn_ai_3'),
                          localizations.translate('learn_ai_4'),
                          localizations.translate('learn_ai_5'),
                        ],
                        color: const Color(0xFFE91E63),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '🚀',
                        title: localizations.translate('ai_future'),
                        content: [
                          localizations.translate('future_ai_1'),
                          localizations.translate('future_ai_2'),
                          localizations.translate('future_ai_3'),
                          localizations.translate('future_ai_4'),
                          localizations.translate('future_ai_5'),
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
