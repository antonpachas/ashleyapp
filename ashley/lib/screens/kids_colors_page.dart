import 'dart:math';
import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

class KidsColorsPage extends StatefulWidget {
  const KidsColorsPage({super.key});

  @override
  State<KidsColorsPage> createState() => _KidsColorsPageState();
}

class _KidsColorsPageState extends State<KidsColorsPage>
    with TickerProviderStateMixin {
  late AnimationController _bounceController;
  late AnimationController _confettiController;
  late Animation<double> _bounceAnimation;

  int _score = 0;
  String _currentColorName = '';
  Color _currentColor = Colors.red;
  List<Color> _colorOptions = [];
  Color _correctAnswer = Colors.red;
  bool _showResult = false;
  bool _isCorrect = false;
  String _resultMessage = '';
  Color _resultColor = Colors.grey;

  // Diccionario de colores con sus nombres
  final Map<String, Color> _colorDictionary = {
    'Rojo': Colors.red,
    'Azul': Colors.blue,
    'Verde': Colors.green,
    'Amarillo': Colors.yellow,
    'Naranja': Colors.orange,
    'Rosa': Colors.pink,
    'Morado': Colors.purple,
    'Marrón': Colors.brown,
    'Negro': Colors.black,
    'Blanco': Colors.white,
    'Gris': Colors.grey,
    'Cian': Colors.cyan,
    'Lima': Colors.lime,
    'Índigo': Colors.indigo,
    'Teal': Colors.teal,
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
    _generateNewColor();
  }

  @override
  void dispose() {
    _bounceController.dispose();
    _confettiController.dispose();
    super.dispose();
  }

  void _generateNewColor() {
    final random = Random();
    final colorNames = _colorDictionary.keys.toList();
    _currentColorName = colorNames[random.nextInt(colorNames.length)];
    _currentColor = _colorDictionary[_currentColorName]!;
    _correctAnswer = _currentColor;

    // Crear opciones de colores incorrectas
    final allColors = _colorDictionary.values.toList();
    allColors.remove(_currentColor);
    allColors.shuffle();

    _colorOptions = [_currentColor, allColors[0], allColors[1]];
    _colorOptions.shuffle();

    setState(() {
      _showResult = false;
    });
  }

  void _checkAnswer(Color selectedColor) {
    _isCorrect = selectedColor == _correctAnswer;

    setState(() {
      _showResult = true;
      if (_isCorrect) {
        _resultMessage = AppLocalizations.of(
          context,
        )!.translate('perfect_colors');
        _resultColor = Colors.green;
        _score += 10;
        _bounceController.forward().then((_) {
          _bounceController.reverse();
        });
        _showConfettiPopup();
      } else {
        _resultMessage = AppLocalizations.of(
          context,
        )!.translate('try_again_colors');
        _resultColor = Colors.red;
      }
    });
  }

  void _nextColor() {
    _generateNewColor();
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
            colors: [Color(0xFF3F51B5), Color(0xFF2196F3), Color(0xFF00BCD4)],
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
                        localizations.translate('learn_colors'),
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

                // Color principal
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
                        localizations.translate('which_color_is'),
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 30),

                      // Color grande
                      AnimatedBuilder(
                        animation: _bounceAnimation,
                        builder: (context, child) {
                          return Transform.scale(
                            scale: _bounceAnimation.value,
                            child: Container(
                              width: 150,
                              height: 150,
                              decoration: BoxDecoration(
                                color: _currentColor,
                                borderRadius: BorderRadius.circular(75),
                                boxShadow: [
                                  BoxShadow(
                                    color: _currentColor.withOpacity(0.4),
                                    blurRadius: 20,
                                    offset: const Offset(0, 10),
                                  ),
                                ],
                                border: Border.all(
                                  color: Colors.white,
                                  width: 4,
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  _currentColorName,
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color:
                                        _currentColor == Colors.yellow ||
                                            _currentColor == Colors.white ||
                                            _currentColor == Colors.lime
                                        ? Colors.black
                                        : Colors.white,
                                    shadows: [
                                      Shadow(
                                        color: Colors.black.withOpacity(0.5),
                                        offset: const Offset(1, 1),
                                        blurRadius: 2,
                                      ),
                                    ],
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 30),

                      // Opciones de colores
                      if (!_showResult) ...[
                        ..._colorOptions.map(
                          (color) => Padding(
                            padding: const EdgeInsets.only(bottom: 15),
                            child: GestureDetector(
                              onTap: () => _checkAnswer(color),
                              child: Container(
                                width: double.infinity,
                                height: 60,
                                decoration: BoxDecoration(
                                  color: color,
                                  borderRadius: BorderRadius.circular(15),
                                  border: Border.all(
                                    color: Colors.white,
                                    width: 3,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: color.withOpacity(0.3),
                                      blurRadius: 8,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: Center(
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 20,
                                      vertical: 8,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.9),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Text(
                                      _colorDictionary.keys.firstWhere(
                                        (key) => _colorDictionary[key] == color,
                                      ),
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: color,
                                      ),
                                    ),
                                  ),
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
                                  localizations.translate('correct_color_is'),
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.grey[600],
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      width: 30,
                                      height: 30,
                                      decoration: BoxDecoration(
                                        color: _correctAnswer,
                                        borderRadius: BorderRadius.circular(15),
                                        border: Border.all(
                                          color: Colors.white,
                                          width: 2,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Text(
                                      _currentColorName,
                                      style: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF3F51B5),
                                      ),
                                    ),
                                  ],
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
                              onTap: _nextColor,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 25,
                                  vertical: 12,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF3F51B5),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      localizations.next,
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                    SizedBox(width: 8),
                                    Text('➡️', style: TextStyle(fontSize: 16)),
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
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                    SizedBox(width: 8),
                                    Text('🔙', style: TextStyle(fontSize: 16)),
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
