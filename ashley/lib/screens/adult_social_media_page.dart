import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

class AdultSocialMediaPage extends StatelessWidget {
  const AdultSocialMediaPage({super.key});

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
                        localizations.translate('social_media_title'),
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
                        title: localizations.translate(
                          'what_is_digital_marketing',
                        ),
                        content: [
                          localizations.translate('digital_marketing_1'),
                          localizations.translate('digital_marketing_2'),
                          localizations.translate('digital_marketing_3'),
                        ],
                        color: const Color(0xFFE91E63),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '📸',
                        title: localizations.translate('main_platforms'),
                        content: [
                          localizations.translate('platforms_social_1'),
                          localizations.translate('platforms_social_2'),
                          localizations.translate('platforms_social_3'),
                          localizations.translate('platforms_social_4'),
                          localizations.translate('platforms_social_5'),
                        ],
                        color: const Color(0xFF9C27B0),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '📊',
                        title: localizations.translate('content_strategies'),
                        content: [
                          localizations.translate('strategies_content_1'),
                          localizations.translate('strategies_content_2'),
                          localizations.translate('strategies_content_3'),
                          localizations.translate('strategies_content_4'),
                          localizations.translate('strategies_content_5'),
                        ],
                        color: const Color(0xFF673AB7),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '🎯',
                        title: localizations.translate('social_media_ads'),
                        content: [
                          localizations.translate('ads_content_1'),
                          localizations.translate('ads_content_2'),
                          localizations.translate('ads_content_3'),
                          localizations.translate('ads_content_4'),
                          localizations.translate('ads_content_5'),
                        ],
                        color: const Color(0xFFE91E63),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '📈',
                        title: localizations.translate('metrics_analytics'),
                        content: [
                          localizations.translate('metrics_content_1'),
                          localizations.translate('metrics_content_2'),
                          localizations.translate('metrics_content_3'),
                          localizations.translate('metrics_content_4'),
                          localizations.translate('metrics_content_5'),
                        ],
                        color: const Color(0xFF9C27B0),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '💡',
                        title: localizations.translate('best_practices_social'),
                        content: [
                          localizations.translate('practices_social_1'),
                          localizations.translate('practices_social_2'),
                          localizations.translate('practices_social_3'),
                          localizations.translate('practices_social_4'),
                          localizations.translate('practices_social_5'),
                        ],
                        color: const Color(0xFF673AB7),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '🛡️',
                        title: localizations.translate('reputation_management'),
                        content: [
                          localizations.translate('reputation_content_1'),
                          localizations.translate('reputation_content_2'),
                          localizations.translate('reputation_content_3'),
                          localizations.translate('reputation_content_4'),
                          localizations.translate('reputation_content_5'),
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
