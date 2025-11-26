import 'dart:math';
import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

class KidsMathPage extends StatefulWidget {
  const KidsMathPage({super.key});

  @override
  State<KidsMathPage> createState() => _KidsMathPageState();
}

class _KidsMathPageState extends State<KidsMathPage>
    with TickerProviderStateMixin {
  late AnimationController _confettiController;
  late AnimationController _bounceController;
  late Animation<double> _bounceAnimation;

  int _score = 0;
  int _currentNumber1 = 0;
  int _currentNumber2 = 0;
  String _currentOperation = '';
  int _correctAnswer = 0;
  String _userAnswer = '';
  bool _showResult = false;
  bool _isCorrect = false;
  String _resultMessage = '';
  Color _resultColor = Colors.grey;

  @override
  void initState() {
    super.initState();
    _confettiController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _bounceController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _bounceAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(parent: _bounceController, curve: Curves.elasticOut),
    );
    _generateNewProblem();
  }

  @override
  void dispose() {
    _confettiController.dispose();
    _bounceController.dispose();
    super.dispose();
  }

  void _generateNewProblem() {
    final random = Random();
    _currentNumber1 = random.nextInt(10) + 1;
    _currentNumber2 = random.nextInt(10) + 1;

    final operations = ['+', '-', '×', '÷'];
    _currentOperation = operations[random.nextInt(operations.length)];

    switch (_currentOperation) {
      case '+':
        _correctAnswer = _currentNumber1 + _currentNumber2;
        break;
      case '-':
        // Asegurar que el resultado sea positivo
        if (_currentNumber1 < _currentNumber2) {
          int temp = _currentNumber1;
          _currentNumber1 = _currentNumber2;
          _currentNumber2 = temp;
        }
        _correctAnswer = _currentNumber1 - _currentNumber2;
        break;
      case '×':
        _correctAnswer = _currentNumber1 * _currentNumber2;
        break;
      case '÷':
        // Asegurar división exacta
        _correctAnswer = _currentNumber1;
        _currentNumber1 = _correctAnswer * _currentNumber2;
        break;
    }

    setState(() {
      _userAnswer = '';
      _showResult = false;
    });
  }

  void _checkAnswer() {
    if (_userAnswer.isEmpty) return;

    int userAnswerInt = int.tryParse(_userAnswer) ?? 0;
    _isCorrect = userAnswerInt == _correctAnswer;

    setState(() {
      _showResult = true;
      if (_isCorrect) {
        _resultMessage = AppLocalizations.of(context)!.translate('very_good');
        _resultColor = Colors.green;
        _score += 10;
        _bounceController.forward().then((_) {
          _bounceController.reverse();
        });
        _showConfettiPopup();
      } else {
        _resultMessage = AppLocalizations.of(context)!.translate('try_again_math');
        _resultColor = Colors.red;
      }
    });
  }

  void _nextProblem() {
    _generateNewProblem();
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
            colors: [Color(0xFFE91E63), Color(0xFF9C27B0), Color(0xFF673AB7)],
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
                        localizations.translate('math_fun_title'),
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

                // Problema matemático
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
                        localizations.translate('solve_this_operation'),
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 30),

                      // Operación matemática
                      AnimatedBuilder(
                        animation: _bounceAnimation,
                        builder: (context, child) {
                          return Transform.scale(
                            scale: _bounceAnimation.value,
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  _buildNumberBox(_currentNumber1.toString()),
                                  const SizedBox(width: 10),
                                  _buildOperationBox(_currentOperation),
                                  const SizedBox(width: 10),
                                  _buildNumberBox(_currentNumber2.toString()),
                                  const SizedBox(width: 10),
                                  const Text(
                                    '=',
                                    style: TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  _buildAnswerBox(),
                                ],
                              ),
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 30),

                      // Botón de comprobar
                      if (!_showResult)
                        GestureDetector(
                          onTap: _checkAnswer,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 40,
                              vertical: 15,
                            ),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFF4CAF50), Color(0xFF8BC34A)],
                              ),
                              borderRadius: BorderRadius.circular(25),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.green.withOpacity(0.3),
                                  blurRadius: 10,
                                  offset: const Offset(0, 5),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  localizations.check,
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                const Text('✅', style: TextStyle(fontSize: 20)),
                              ],
                            ),
                          ),
                        ),

                      // Resultado
                      if (_showResult) ...[
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: _resultColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(color: _resultColor, width: 2),
                          ),
                          child: Text(
                            _resultMessage,
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: _resultColor,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            GestureDetector(
                              onTap: _nextProblem,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 25,
                                  vertical: 12,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF2196F3),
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

  Widget _buildNumberBox(String number) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: const Color(0xFFE3F2FD),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFF2196F3), width: 2),
      ),
      child: Center(
        child: Text(
          number,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1976D2),
          ),
        ),
      ),
    );
  }

  Widget _buildOperationBox(String operation) {
    return Container(
      width: 45,
      height: 45,
      decoration: BoxDecoration(
        color: const Color(0xFFFFF3E0),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFFF9800), width: 2),
      ),
      child: Center(
        child: Text(
          operation,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFFF57C00),
          ),
        ),
      ),
    );
  }

  Widget _buildAnswerBox() {
    return Container(
      width: 75,
      height: 50,
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey[400]!, width: 2),
      ),
      child: Center(
        child: TextField(
          controller: TextEditingController(text: _userAnswer),
          onChanged: (value) {
            setState(() {
              _userAnswer = value;
            });
          },
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            border: InputBorder.none,
            hintText: '?',
            hintStyle: TextStyle(fontSize: 20, color: Colors.grey),
            contentPadding: EdgeInsets.symmetric(horizontal: 6, vertical: 10),
          ),
        ),
      ),
    );
  }
}
