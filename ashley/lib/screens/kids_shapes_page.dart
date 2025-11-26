import 'dart:math';
import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

class KidsShapesPage extends StatefulWidget {
  const KidsShapesPage({super.key});

  @override
  State<KidsShapesPage> createState() => _KidsShapesPageState();
}

class _KidsShapesPageState extends State<KidsShapesPage>
    with TickerProviderStateMixin {
  late AnimationController _bounceController;
  late AnimationController _confettiController;
  late Animation<double> _bounceAnimation;

  int _score = 0;
  String _currentShapeName = '';
  String _currentShape = '';
  List<String> _shapeOptions = [];
  String _correctAnswer = '';
  bool _showResult = false;
  bool _isCorrect = false;
  String _resultMessage = '';
  Color _resultColor = Colors.grey;

  // Diccionario de formas con sus nombres
  final Map<String, String> _shapeDictionary = {
    'Círculo': '⭕',
    'Cuadrado': '⬜',
    'Triángulo': '🔺',
    'Rectángulo': '⬛',
    'Rombo': '🔷',
    'Estrella': '⭐',
    'Corazón': '❤️',
    'Luna': '🌙',
    'Sol': '☀️',
    'Flor': '🌸',
    'Mariposa': '🦋',
    'Casa': '🏠',
    'Árbol': '🌳',
    'Nube': '☁️',
    'Pez': '🐠',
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
    _generateNewShape();
  }

  @override
  void dispose() {
    _bounceController.dispose();
    _confettiController.dispose();
    super.dispose();
  }

  void _generateNewShape() {
    final random = Random();
    final shapeNames = _shapeDictionary.keys.toList();
    _currentShapeName = shapeNames[random.nextInt(shapeNames.length)];
    _currentShape = _shapeDictionary[_currentShapeName]!;
    _correctAnswer = _currentShapeName;

    // Crear opciones de formas incorrectas
    final allShapeNames = _shapeDictionary.keys.toList();
    allShapeNames.remove(_currentShapeName);
    allShapeNames.shuffle();

    _shapeOptions = [_currentShapeName, allShapeNames[0], allShapeNames[1]];
    _shapeOptions.shuffle();

    setState(() {
      _showResult = false;
    });
  }

  void _checkAnswer(String selectedShape) {
    _isCorrect = selectedShape == _correctAnswer;

    setState(() {
      _showResult = true;
      if (_isCorrect) {
        _resultMessage = AppLocalizations.of(
          context,
        )!.translate('excellent_shapes');
        _resultColor = Colors.green;
        _score += 10;
        _bounceController.forward().then((_) {
          _bounceController.reverse();
        });
        _showConfettiPopup();
      } else {
        _resultMessage = AppLocalizations.of(
          context,
        )!.translate('try_again_shapes');
        _resultColor = Colors.red;
      }
    });
  }

  void _nextShape() {
    _generateNewShape();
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
            colors: [Color(0xFFFF9800), Color(0xFFFF5722), Color(0xFFE91E63)],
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
                        localizations.translate('learn_shapes'),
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

                // Forma principal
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
                        localizations.translate('what_shape_is_this'),
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 30),

                      // Forma grande
                      AnimatedBuilder(
                        animation: _bounceAnimation,
                        builder: (context, child) {
                          return Transform.scale(
                            scale: _bounceAnimation.value,
                            child: Container(
                              width: 150,
                              height: 150,
                              decoration: BoxDecoration(
                                color: Colors.grey[100],
                                borderRadius: BorderRadius.circular(75),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 15,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                                border: Border.all(
                                  color: Colors.grey[300]!,
                                  width: 3,
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  _currentShape,
                                  style: const TextStyle(fontSize: 80),
                                ),
                              ),
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 30),

                      // Opciones de formas
                      if (!_showResult) ...[
                        ..._shapeOptions.map(
                          (shapeName) => Padding(
                            padding: const EdgeInsets.only(bottom: 15),
                            child: GestureDetector(
                              onTap: () => _checkAnswer(shapeName),
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 15,
                                ),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      const Color(0xFFFF9800).withOpacity(0.1),
                                      const Color(0xFFFF5722).withOpacity(0.1),
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(15),
                                  border: Border.all(
                                    color: const Color(0xFFFF9800),
                                    width: 2,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(
                                        0xFFFF9800,
                                      ).withOpacity(0.2),
                                      blurRadius: 8,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    Text(
                                      _shapeDictionary[shapeName]!,
                                      style: const TextStyle(fontSize: 30),
                                    ),
                                    const SizedBox(width: 15),
                                    Expanded(
                                      child: Text(
                                        shapeName,
                                        style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xFFFF9800),
                                        ),
                                      ),
                                    ),
                                  ],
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
                                  localizations.translate('correct_shape_is'),
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.grey[600],
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      _currentShape,
                                      style: const TextStyle(fontSize: 40),
                                    ),
                                    const SizedBox(width: 10),
                                    Text(
                                      _currentShapeName,
                                      style: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFFFF9800),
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
                              onTap: _nextShape,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 25,
                                  vertical: 12,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFF9800),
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
