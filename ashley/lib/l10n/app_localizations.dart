import 'package:flutter/material.dart';
import 'translations_complete.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static Map<String, Map<String, String>> get _localizedValues {
    // Merge base translations with complete translations
    final base = {
      'es': {
        // Main Screen
        'app_title': 'TecnoFacil',
        'app_subtitle': '¡Aprende tecnología de forma fácil!',
        'select_profile':
            'Selecciona tu perfil para comenzar tu aventura tecnológica',
        'i_am_child': 'Soy niñ@',
        'child_subtitle': 'Contenido adaptado para niños',
        'i_am_teen': 'Soy adolescente',
        'teen_subtitle': 'Contenido para jóvenes',
        'i_am_adult': 'Soy adult@',
        'adult_subtitle': 'Contenido para adultos',

        // Kids Options
        'hello_kid': '¡Hola pequeñ@! 👋',
        'what_to_learn': '¿Qué quieres aprender hoy?',
        'choose_activity': 'Elige una actividad divertida',
        'math': 'Matemáticas',
        'math_subtitle': 'Suma, resta y más',
        'letters': 'Letras',
        'letters_subtitle': 'Aprende el ABC',
        'colors': 'Colores',
        'colors_subtitle': 'Rojo, azul, verde...',
        'shapes': 'Formas',
        'shapes_subtitle': 'Círculos y cuadrados',
        'safety': 'Cuidarse',
        'safety_subtitle': 'Aprende a protegerte',
        'you_can': '¡Tú puedes!',

        // Kids Math
        'learn_math': 'Aprende Matemáticas',
        'solve_operation': 'Resuelve la operación:',
        'very_good': '¡Muy bien! 🎉',
        'try_again': 'Inténtalo otra vez 🙌',

        // Teen Options
        'hello_teen': '¡Hola joven! 🚀',
        'explore_tech': 'Explora el mundo de la tecnología',
        'choose_tech_topic': 'Elige un tema para aprender',
        'programming': 'Programación Básica',
        'programming_subtitle': 'Crea tus primeros códigos',
        'cybersecurity': 'Ciberseguridad',
        'cybersecurity_subtitle': 'Protege tu información',
        'web_design': 'Diseño Web',
        'web_design_subtitle': 'Crea sitios increíbles',
        'ai': 'Inteligencia Artificial',
        'ai_subtitle': 'Descubre el futuro',
        'the_future_is_yours': '¡El futuro es tuyo!',

        // Adult Options
        'hello_adult': '¡Hola adult@! 💼',
        'learn_technology': 'Aprende sobre Tecnología',
        'choose_topic': 'Elige un tema de interés',
        'digital_tools': 'Herramientas Digitales',
        'digital_tools_subtitle': 'Productividad y organización',
        'ecommerce': 'Comercio Electrónico',
        'ecommerce_subtitle': 'Vender online',
        'social_media': 'Redes Sociales y Marketing',
        'social_media_subtitle': 'Marketing digital',
        'cloud_computing': 'Computación en la Nube',
        'cloud_computing_subtitle': 'Almacenamiento y servicios',
        'keep_learning': '¡Sigue aprendiendo!',

        // Common
        'back': 'Volver',
        'next': 'Siguiente',
        'check': 'Comprobar',
        'understood': 'Entendido',
        'coming_soon': 'Próximamente',
      },
      'en': {
        // Main Screen
        'app_title': 'TecnoFacil',
        'app_subtitle': 'Learn technology easily!',
        'select_profile':
            'Select your profile to start your technological adventure',
        'i_am_child': "I'm a child",
        'child_subtitle': 'Content adapted for children',
        'i_am_teen': "I'm a teenager",
        'teen_subtitle': 'Content for young people',
        'i_am_adult': "I'm an adult",
        'adult_subtitle': 'Content for adults',

        // Kids Options
        'hello_kid': 'Hello little one! 👋',
        'what_to_learn': 'What do you want to learn today?',
        'choose_activity': 'Choose a fun activity',
        'math': 'Mathematics',
        'math_subtitle': 'Addition, subtraction and more',
        'letters': 'Letters',
        'letters_subtitle': 'Learn the ABC',
        'colors': 'Colors',
        'colors_subtitle': 'Red, blue, green...',
        'shapes': 'Shapes',
        'shapes_subtitle': 'Circles and squares',
        'safety': 'Stay Safe',
        'safety_subtitle': 'Learn to protect yourself',
        'you_can': 'You can do it!',

        // Kids Math
        'learn_math': 'Learn Mathematics',
        'solve_operation': 'Solve the operation:',
        'very_good': 'Very good! 🎉',
        'try_again': 'Try again 🙌',

        // Teen Options
        'hello_teen': 'Hello young person! 🚀',
        'explore_tech': 'Explore the world of technology',
        'choose_tech_topic': 'Choose a topic to learn',
        'programming': 'Basic Programming',
        'programming_subtitle': 'Create your first codes',
        'cybersecurity': 'Cybersecurity',
        'cybersecurity_subtitle': 'Protect your information',
        'web_design': 'Web Design',
        'web_design_subtitle': 'Create amazing sites',
        'ai': 'Artificial Intelligence',
        'ai_subtitle': 'Discover the future',
        'the_future_is_yours': 'The future is yours!',

        // Adult Options
        'hello_adult': 'Hello adult! 💼',
        'learn_technology': 'Learn about Technology',
        'choose_topic': 'Choose a topic of interest',
        'digital_tools': 'Digital Tools',
        'digital_tools_subtitle': 'Productivity and organization',
        'ecommerce': 'E-commerce',
        'ecommerce_subtitle': 'Sell online',
        'social_media': 'Social Media and Marketing',
        'social_media_subtitle': 'Digital marketing',
        'cloud_computing': 'Cloud Computing',
        'cloud_computing_subtitle': 'Storage and services',
        'keep_learning': 'Keep learning!',

        // Common
        'back': 'Back',
        'next': 'Next',
        'check': 'Check',
        'understood': 'Understood',
        'coming_soon': 'Coming Soon',
      },
    };

    // Merge with complete translations
    final complete = CompleteTranslations.allTranslations;
    return {
      'es': {...base['es']!, ...complete['es']!},
      'en': {...base['en']!, ...complete['en']!},
    };
  }

  String translate(String key) {
    return _localizedValues[locale.languageCode]?[key] ?? key;
  }

  // Getters for common translations
  String get appTitle => translate('app_title');
  String get appSubtitle => translate('app_subtitle');
  String get selectProfile => translate('select_profile');
  String get iAmChild => translate('i_am_child');
  String get childSubtitle => translate('child_subtitle');
  String get iAmTeen => translate('i_am_teen');
  String get teenSubtitle => translate('teen_subtitle');
  String get iAmAdult => translate('i_am_adult');
  String get adultSubtitle => translate('adult_subtitle');
  String get helloKid => translate('hello_kid');
  String get whatToLearn => translate('what_to_learn');
  String get chooseActivity => translate('choose_activity');
  String get math => translate('math');
  String get mathSubtitle => translate('math_subtitle');
  String get letters => translate('letters');
  String get lettersSubtitle => translate('letters_subtitle');
  String get colors => translate('colors');
  String get colorsSubtitle => translate('colors_subtitle');
  String get shapes => translate('shapes');
  String get shapesSubtitle => translate('shapes_subtitle');
  String get safety => translate('safety');
  String get safetySubtitle => translate('safety_subtitle');
  String get youCan => translate('you_can');
  String get learnMath => translate('learn_math');
  String get solveOperation => translate('solve_operation');
  String get veryGood => translate('very_good');
  String get tryAgain => translate('try_again');
  String get helloTeen => translate('hello_teen');
  String get exploreTech => translate('explore_tech');
  String get chooseTechTopic => translate('choose_tech_topic');
  String get programming => translate('programming');
  String get programmingSubtitle => translate('programming_subtitle');
  String get cybersecurity => translate('cybersecurity');
  String get cybersecuritySubtitle => translate('cybersecurity_subtitle');
  String get webDesign => translate('web_design');
  String get webDesignSubtitle => translate('web_design_subtitle');
  String get ai => translate('ai');
  String get aiSubtitle => translate('ai_subtitle');
  String get theFutureIsYours => translate('the_future_is_yours');
  String get helloAdult => translate('hello_adult');
  String get learnTechnology => translate('learn_technology');
  String get chooseTopic => translate('choose_topic');
  String get digitalTools => translate('digital_tools');
  String get digitalToolsSubtitle => translate('digital_tools_subtitle');
  String get ecommerce => translate('ecommerce');
  String get ecommerceSubtitle => translate('ecommerce_subtitle');
  String get socialMedia => translate('social_media');
  String get socialMediaSubtitle => translate('social_media_subtitle');
  String get cloudComputing => translate('cloud_computing');
  String get cloudComputingSubtitle => translate('cloud_computing_subtitle');
  String get keepLearning => translate('keep_learning');
  String get back => translate('back');
  String get next => translate('next');
  String get check => translate('check');
  String get understood => translate('understood');
  String get comingSoon => translate('coming_soon');
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['es', 'en'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
