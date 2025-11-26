import 'package:flutter/material.dart';

class AdultEcommercePage extends StatelessWidget {
  const AdultEcommercePage({super.key});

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
                        'Comercio Electrónico',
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
                        title: '¿Qué es el Comercio Electrónico?',
                        content: [
                          'El e-commerce es la compra y venta de productos o servicios a través de internet.',
                          'Incluye desde tiendas online hasta marketplaces como Amazon, Mercado Libre, etc.',
                          'Es una forma cada vez más popular de hacer negocios en la era digital.',
                        ],
                        color: const Color(0xFF4CAF50),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '🏪',
                        title: 'Tipos de E-commerce',
                        content: [
                          'B2C (Business to Consumer): Empresas vendiendo a consumidores finales.',
                          'B2B (Business to Business): Empresas vendiendo a otras empresas.',
                          'C2C (Consumer to Consumer): Personas vendiendo a otras personas.',
                          'Marketplaces: Plataformas donde múltiples vendedores ofrecen productos.',
                          'Cada tipo tiene sus características y estrategias específicas.',
                        ],
                        color: const Color(0xFF8BC34A),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '🛍️',
                        title: 'Plataformas Populares',
                        content: [
                          'Shopify: Fácil de usar, ideal para principiantes.',
                          'WooCommerce: Plugin de WordPress, muy flexible.',
                          'Mercado Libre: Marketplace líder en Latinoamérica.',
                          'Amazon: La plataforma más grande del mundo.',
                          'Etsy: Especializada en productos artesanales y únicos.',
                        ],
                        color: const Color(0xFFCDDC39),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '💳',
                        title: 'Métodos de Pago',
                        content: [
                          'Tarjetas de crédito/débito: El método más común.',
                          'PayPal: Seguro y ampliamente aceptado.',
                          'Transferencias bancarias: Para compras grandes.',
                          'Pagos digitales: Apple Pay, Google Pay, etc.',
                          'Criptomonedas: Opción emergente para algunos negocios.',
                        ],
                        color: const Color(0xFF4CAF50),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '📦',
                        title: 'Logística y Envíos',
                        content: [
                          'Elige un método de envío confiable y con seguimiento.',
                          'Calcula correctamente los costos de envío.',
                          'Considera ofrecer envío gratis para aumentar ventas.',
                          'Empaca tus productos de forma segura y profesional.',
                          'Comunica claramente los tiempos de entrega a tus clientes.',
                        ],
                        color: const Color(0xFF8BC34A),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '📈',
                        title: 'Marketing para E-commerce',
                        content: [
                          'SEO: Optimiza tu tienda para buscadores.',
                          'Redes sociales: Usa Instagram, Facebook para promocionar.',
                          'Email marketing: Mantén contacto con tus clientes.',
                          'Publicidad online: Google Ads, Facebook Ads.',
                          'Contenido de calidad: Blog, videos, guías de productos.',
                        ],
                        color: const Color(0xFFCDDC39),
                      ),
                      const SizedBox(height: 20),
                      _buildSection(
                        icon: '✅',
                        title: 'Consejos para Empezar',
                        content: [
                          '1. Investiga tu mercado y competencia antes de empezar.',
                          '2. Elige productos que conozcas y en los que creas.',
                          '3. Comienza con una plataforma simple y escalable.',
                          '4. Invierte en fotografía de calidad para tus productos.',
                          '5. Ofrece excelente atención al cliente desde el inicio.',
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
