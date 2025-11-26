import 'dart:math';
import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

class KidsLettersPage extends StatefulWidget {
  const KidsLettersPage({super.key});

  @override
  State<KidsLettersPage> createState() => _KidsLettersPageState();
}

class _KidsLettersPageState extends State<KidsLettersPage>
    with TickerProviderStateMixin {
  late AnimationController _bounceController;
  late AnimationController _confettiController;
  late Animation<double> _bounceAnimation;

  int _score = 0;
  String _currentLetter = '';
  List<String> _wordOptions = [];
  String _correctAnswer = '';
  bool _showResult = false;
  bool _isCorrect = false;
  String _resultMessage = '';
  Color _resultColor = Colors.grey;

  // Diccionario de palabras con sus letras iniciales
  final Map<String, List<String>> _wordDictionary = {
    'A': ['Abeja', 'Araña', 'Avión', 'Arcoíris', 'Árbol'],
    'B': ['Barco', 'Bicicleta', 'Ballena', 'Botón', 'Búho'],
    'C': ['Casa', 'Coche', 'Conejo', 'Cereza', 'Círculo'],
    'D': ['Delfín', 'Dinosaurio', 'Dado', 'Diente', 'Dulce'],
    'E': ['Elefante', 'Estrella', 'Escuela', 'Enano', 'Escalera'],
    'F': ['Flor', 'Fuego', 'Familia', 'Foca', 'Fiesta'],
    'G': ['Gato', 'Guitarra', 'Globo', 'Girasol', 'Gorila'],
    'H': ['Helado', 'Hormiga', 'Hada', 'Huevo', 'Hongo'],
    'I': ['Iglú', 'Isla', 'Insecto', 'Imán', 'Iris'],
    'J': ['Jirafa', 'Juguete', 'Jabón', 'Jirafa', 'Jarrón'],
    'K': ['Koala', 'Kiwi', 'Kárate', 'Kiosco', 'Kilo'],
    'L': ['León', 'Luna', 'Lápiz', 'Libro', 'Lámpara'],
    'M': ['Mariposa', 'Mesa', 'Manzana', 'Mono', 'Música'],
    'N': ['Nube', 'Naranja', 'Nido', 'Número', 'Nieve'],
    'Ñ': ['Ñandú', 'Ñoño', 'Ñame', 'Ñu', 'Ñoqui'],
    'O': ['Oso', 'Ojo', 'Oreja', 'Oveja', 'Octágono'],
    'P': ['Perro', 'Pez', 'Pájaro', 'Pelota', 'Piano'],
    'Q': ['Queso', 'Quetzal', 'Quince', 'Quimera', 'Quiosco'],
    'R': ['Rosa', 'Ratón', 'Rana', 'Rey', 'Rueda'],
    'S': ['Sol', 'Serpiente', 'Silla', 'Sandía', 'Sombrero'],
    'T': ['Tigre', 'Tortuga', 'Tren', 'Tomate', 'Trompeta'],
    'U': ['Uva', 'Unicornio', 'Uña', 'Uno', 'Ukelele'],
    'V': ['Vaca', 'Violín', 'Vaso', 'Ventana', 'Vestido'],
    'W': ['Waffle', 'Wifi', 'Windsurf', 'Wok', 'Waffle'],
    'X': ['Xilófono', 'Xenón', 'Xenofobia', 'Xilografía', 'Xenón'],
    'Y': ['Yogur', 'Yate', 'Yema', 'Yoga', 'Yunque'],
    'Z': ['Zorro', 'Zapato', 'Zebra', 'Zanahoria', 'Zoológico'],
  };

  @override
  void initState() {
    super.initState();
    _bounceController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _confettiController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _bounceAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(parent: _bounceController, curve: Curves.elasticOut),
    );
    _generateNewLetter();
  }

  @override
  void dispose() {
    _bounceController.dispose();
    _confettiController.dispose();
    super.dispose();
  }

  void _generateNewLetter() {
    final random = Random();
    final letters = _wordDictionary.keys.toList();
    _currentLetter = letters[random.nextInt(letters.length)];

    final words = _wordDictionary[_currentLetter]!;
    _correctAnswer = words[random.nextInt(words.length)];

    // Crear opciones incorrectas
    final allWords = _wordDictionary.values.expand((x) => x).toList();
    allWords.remove(_correctAnswer);
    allWords.shuffle();

    _wordOptions = [_correctAnswer, allWords[0], allWords[1]];
    _wordOptions.shuffle();

    setState(() {
      _showResult = false;
    });
  }

  void _checkAnswer(String selectedWord) {
    _isCorrect = selectedWord == _correctAnswer;

    setState(() {
      _showResult = true;
      if (_isCorrect) {
        _resultMessage = AppLocalizations.of(context)!.translate('excellent_letters');
        _resultColor = Colors.green;
        _score += 10;
        _bounceController.forward().then((_) {
          _bounceController.reverse();
        });
        _showConfettiPopup();
      } else {
        _resultMessage = AppLocalizations.of(context)!.translate('try_again_letters');
        _resultColor = Colors.red;
      }
    });
  }

  void _nextLetter() {
    _generateNewLetter();
  }

  void _showConfettiPopup() {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: GestureDetector(
            onTap: () {
              Navigator.of(context).pop();
              _confettiController.reset();
            },
            child: AnimatedBuilder(
              animation: _confettiController,
              builder: (context, child) {
                return Center(
                  child: Text(
                    '🎉',
                    style: TextStyle(fontSize: 120 * _confettiController.value),
                  ),
                );
              },
            ),
          ),
        );
      },
    );

    _confettiController.forward().then((_) {
      Future.delayed(const Duration(milliseconds: 200), () {
        Navigator.of(context).pop();
        _confettiController.reset();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF9C27B0), Color(0xFF673AB7), Color(0xFF3F51B5)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                // Header con puntuación y botón de regreso
                Row(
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
                        localizations.translate('learn_letters'),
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
                    // Puntuación
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text('⭐', style: TextStyle(fontSize: 20)),
                          const SizedBox(width: 5),
                          Text(
                            '$_score',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                // Letra principal
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(30),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Text(
                        localizations.translate('what_word_starts_with'),
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 30),

                      // Letra grande
                      AnimatedBuilder(
                        animation: _bounceAnimation,
                        builder: (context, child) {
                          return Transform.scale(
                            scale: _bounceAnimation.value,
                            child: Container(
                              width: 120,
                              height: 120,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFF9C27B0),
                                    Color(0xFF673AB7),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(60),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(
                                      0xFF9C27B0,
                                    ).withOpacity(0.3),
                                    blurRadius: 15,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                              ),
                              child: Center(
                                child: Text(
                                  _currentLetter,
                                  style: const TextStyle(
                                    fontSize: 60,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 30),

                      // Opciones de palabras
                      if (!_showResult) ...[
                        ..._wordOptions.map(
                          (word) => Padding(
                            padding: const EdgeInsets.only(bottom: 15),
                            child: GestureDetector(
                              onTap: () => _checkAnswer(word),
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 15,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.grey[100],
                                  borderRadius: BorderRadius.circular(15),
                                  border: Border.all(
                                    color: Colors.grey[300]!,
                                    width: 2,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.05),
                                      blurRadius: 5,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Text(
                                  word,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black87,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],

                      // Resultado
                      if (_showResult) ...[
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: _resultColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(color: _resultColor, width: 2),
                          ),
                          child: Column(
                            children: [
                              Text(
                                _resultMessage,
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: _resultColor,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 10),
                              if (_isCorrect) ...[
                                Text(
                                  localizations.translate('correct_word_is'),
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.grey[600],
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  _correctAnswer,
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF9C27B0),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            GestureDetector(
                              onTap: _nextLetter,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 25,
                                  vertical: 12,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF9C27B0),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      localizations.next,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    const Text('➡️', style: TextStyle(fontSize: 16)),
                                  ],
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () => Navigator.pop(context),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 25,
                                  vertical: 12,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.grey[600],
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      localizations.back,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    const Text('🔙', style: TextStyle(fontSize: 16)),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),

                const Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
