import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

class AdultEcommercePage extends StatelessWidget {
  const AdultEcommercePage({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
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
                    Expanded(
                      child: Text(
                        localizations.translate('ecommerce_title'),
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
                        icon: '🛒',
                        title: localizations.translate('what_is_ecommerce'),
                        content: [
                          localizations.translate('ecommerce_content_1'),
                          localizations.translate('ecommerce_content_2'),
                          localizations.translate('ecommerce_content_3'),
                        ],
                        color: const Color(0xFF4CAF50),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '🏪',
                        title: localizations.translate('ecommerce_types'),
                        content: [
                          localizations.translate('ecommerce_types_1'),
                          localizations.translate('ecommerce_types_2'),
                          localizations.translate('ecommerce_types_3'),
                          localizations.translate('ecommerce_types_4'),
                          localizations.translate('ecommerce_types_5'),
                        ],
                        color: const Color(0xFF8BC34A),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '🛍️',
                        title: localizations.translate('popular_platforms'),
                        content: [
                          localizations.translate('platforms_content_1'),
                          localizations.translate('platforms_content_2'),
                          localizations.translate('platforms_content_3'),
                          localizations.translate('platforms_content_4'),
                          localizations.translate('platforms_content_5'),
                        ],
                        color: const Color(0xFFCDDC39),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '💳',
                        title: localizations.translate('payment_methods'),
                        content: [
                          localizations.translate('payment_content_1'),
                          localizations.translate('payment_content_2'),
                          localizations.translate('payment_content_3'),
                          localizations.translate('payment_content_4'),
                          localizations.translate('payment_content_5'),
                        ],
                        color: const Color(0xFF4CAF50),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '📦',
                        title: localizations.translate('logistics_shipping'),
                        content: [
                          localizations.translate('logistics_content_1'),
                          localizations.translate('logistics_content_2'),
                          localizations.translate('logistics_content_3'),
                          localizations.translate('logistics_content_4'),
                          localizations.translate('logistics_content_5'),
                        ],
                        color: const Color(0xFF8BC34A),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '📈',
                        title: localizations.translate('ecommerce_marketing'),
                        content: [
                          localizations.translate('ecommerce_marketing_1'),
                          localizations.translate('ecommerce_marketing_2'),
                          localizations.translate('ecommerce_marketing_3'),
                          localizations.translate('ecommerce_marketing_4'),
                          localizations.translate('ecommerce_marketing_5'),
                        ],
                        color: const Color(0xFFCDDC39),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '✅',
                        title: localizations.translate('ecommerce_tips'),
                        content: [
                          localizations.translate('ecommerce_tips_1'),
                          localizations.translate('ecommerce_tips_2'),
                          localizations.translate('ecommerce_tips_3'),
                          localizations.translate('ecommerce_tips_4'),
                          localizations.translate('ecommerce_tips_5'),
                        ],
                        color: const Color(0xFF4CAF50),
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
