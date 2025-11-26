import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

class AdultCloudComputingPage extends StatelessWidget {
  const AdultCloudComputingPage({super.key});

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
                        localizations.translate('cloud_computing_title'),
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
                        title: localizations.translate('what_is_cloud'),
                        content: [
                          localizations.translate('cloud_content_1'),
                          localizations.translate('cloud_content_2'),
                          localizations.translate('cloud_content_3'),
                        ],
                        color: const Color(0xFFFF9800),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '💾',
                        title: localizations.translate('storage_services'),
                        content: [
                          localizations.translate('storage_services_1'),
                          localizations.translate('storage_services_2'),
                          localizations.translate('storage_services_3'),
                          localizations.translate('storage_services_4'),
                          localizations.translate('storage_services_5'),
                        ],
                        color: const Color(0xFFFF5722),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '🖥️',
                        title: localizations.translate('cloud_service_types'),
                        content: [
                          localizations.translate('service_types_1'),
                          localizations.translate('service_types_2'),
                          localizations.translate('service_types_3'),
                          localizations.translate('service_types_4'),
                        ],
                        color: const Color(0xFFE91E63),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '🔒',
                        title: localizations.translate('cloud_security'),
                        content: [
                          localizations.translate('cloud_security_1'),
                          localizations.translate('cloud_security_2'),
                          localizations.translate('cloud_security_3'),
                          localizations.translate('cloud_security_4'),
                          localizations.translate('cloud_security_5'),
                        ],
                        color: const Color(0xFFFF9800),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '💰',
                        title: localizations.translate('cloud_advantages'),
                        content: [
                          localizations.translate('advantages_cloud_1'),
                          localizations.translate('advantages_cloud_2'),
                          localizations.translate('advantages_cloud_3'),
                          localizations.translate('advantages_cloud_4'),
                          localizations.translate('advantages_cloud_5'),
                        ],
                        color: const Color(0xFFFF5722),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '🏢',
                        title: localizations.translate('main_providers'),
                        content: [
                          localizations.translate('providers_content_1'),
                          localizations.translate('providers_content_2'),
                          localizations.translate('providers_content_3'),
                          localizations.translate('providers_content_4'),
                        ],
                        color: const Color(0xFFE91E63),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '📋',
                        title: localizations.translate('when_to_use_cloud'),
                        content: [
                          localizations.translate('use_cloud_1'),
                          localizations.translate('use_cloud_2'),
                          localizations.translate('use_cloud_3'),
                          localizations.translate('use_cloud_4'),
                          localizations.translate('use_cloud_5'),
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
