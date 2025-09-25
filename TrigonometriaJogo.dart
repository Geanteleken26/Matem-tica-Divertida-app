// Arquivo: MemoriaGeoJogo.dart
// PÁGINA DE QUIZ SOBRE TRIGONOMETRIA (9º ANO)
// Feedback visual: opção correta fica verde

import 'package:flutter/material.dart';

class AppConstants {
  static const String appTitle = 'Quiz de Trigonometria';
  static const int totalLives = 3;
  static const Duration fadeDuration = Duration(milliseconds: 400);
}

class Trigonometriajogo extends StatefulWidget {
  const Trigonometriajogo({super.key});

  @override
  State<Trigonometriajogo> createState() => _TrigonometriaJogoState();
}

class _TrigonometriaJogoState extends State<Trigonometriajogo>
    with SingleTickerProviderStateMixin {
  int currentQuestion = 0;
  int lives = AppConstants.totalLives;

  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  int? selectedIndex; // índice da opção escolhida
  bool isAnswered = false; // indica se já respondeu a questão

  final List<Map<String, dynamic>> questions = [
    {
      'question':
      'Um triângulo retângulo possui um ângulo de 90°. Qual é o nome dos outros dois ângulos?',
      'options': ['Ângulos agudos', 'Ângulos retos', 'Ângulos obtusos'],
      'answer': 0
    },
    {
      'question': 'Qual é a razão trigonométrica que relaciona cateto oposto e hipotenusa?',
      'options': ['Seno', 'Cosseno', 'Tangente'],
      'answer': 0
    },
    {
      'question': 'Qual é a razão trigonométrica que relaciona cateto adjacente e hipotenusa?',
      'options': ['Tangente', 'Seno', 'Cosseno'],
      'answer': 2
    },
    {
      'question': 'A tangente de um ângulo em um triângulo retângulo é:',
      'options': [
        'Cateto oposto ÷ Cateto adjacente',
        'Hipotenusa ÷ Cateto oposto',
        'Hipotenusa ÷ Cateto adjacente'
      ],
      'answer': 0
    },
    {
      'question': 'Se um ângulo mede 30°, qual é o valor aproximado de seu seno?',
      'options': ['0,5', '0,87', '1'],
      'answer': 0
    },
    {
      'question': 'Em um triângulo retângulo, se o cateto oposto mede 3 e a hipotenusa mede 5, o seno do ângulo é:',
      'options': ['3/5', '4/5', '5/3'],
      'answer': 0
    },
    {
      'question': 'Qual destas razões trigonométricas nunca pode ser maior que 1?',
      'options': ['Seno e Cosseno', 'Tangente', 'Todas podem'],
      'answer': 0
    },
    {
      'question': 'O cosseno de 60° vale aproximadamente:',
      'options': ['0,5', '0,87', '1'],
      'answer': 0
    },
    {
      'question': 'Se um ângulo mede 45°, qual é o valor da tangente?',
      'options': ['0', '1', '√3'],
      'answer': 1
    },
    {
      'question': 'A hipotenusa em um triângulo retângulo é sempre:',
      'options': ['O menor lado', 'O lado oposto ao ângulo reto', 'Um dos catetos'],
      'answer': 1
    },
  ];

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: AppConstants.fadeDuration);
    _fadeAnimation =
        CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void checkAnswer(int index) {
    setState(() {
      selectedIndex = index;
      isAnswered = true;
    });

    final correctIndex = questions[currentQuestion]['answer'];

    if (index == correctIndex) {
      // Resposta correta
      Future.delayed(const Duration(seconds: 1), () {
        if (currentQuestion < questions.length - 1) {
          setState(() {
            currentQuestion++;
            selectedIndex = null;
            isAnswered = false;
          });
          _controller.forward(from: 0);
        } else {
          _showEndDialog(true);
        }
      });
    } else {
      // Resposta errada
      setState(() {
        lives--;
      });

      Future.delayed(const Duration(seconds: 1), () {
        if (lives <= 0) {
          _showEndDialog(false);
        } else if (currentQuestion < questions.length - 1) {
          setState(() {
            currentQuestion++;
            selectedIndex = null;
            isAnswered = false;
          });
          _controller.forward(from: 0);
        } else {
          _showEndDialog(true);
        }
      });
    }
  } // <- AQUI FECHA A FUNÇÃO CORRETAMENTE ✅

  void _showEndDialog(bool won) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: Text(won ? 'Parabéns!' : 'Fim de Jogo'),
        content: Text(won
            ? 'Você completou o quiz de trigonometria com sucesso!'
            : 'Você perdeu todas as vidas.'),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                currentQuestion = 0;
                lives = AppConstants.totalLives;
                selectedIndex = null;
                isAnswered = false;
              });
              Navigator.of(context).pop();
              _controller.forward(from: 0);
            },
            child: const Text('Jogar novamente'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFEDA24),
      appBar: AppBar(
        title: const Text(AppConstants.appTitle),
        centerTitle: true,
        backgroundColor: Colors.deepOrangeAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildHeader(),
            const SizedBox(height: 20),
            Expanded(
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: _buildQuestionCard(),
              ),
            ),
            _buildOptions(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        LinearProgressIndicator(
          value: (currentQuestion + 1) / questions.length,
          color: Colors.amber[200],
          backgroundColor: Colors.white,
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            lives,
                (index) =>
            const Icon(Icons.favorite, color: Colors.red, size: 28),
          ),
        ),
      ],
    );
  }

  Widget _buildQuestionCard() {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Text(
            questions[currentQuestion]['question'],
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }

  Widget _buildOptions() {
    final correctIndex = questions[currentQuestion]['answer'];

    return Column(
      children: List.generate(
        (questions[currentQuestion]['options'] as List).length,
            (index) {
          Color buttonColor = Colors.blueAccent;

          if (isAnswered && selectedIndex == index) {
            // Se clicou nessa opção
            if (index == correctIndex) {
              buttonColor = Colors.green; // correta -> verde
            } else {
              buttonColor = Colors.red; // errada -> vermelha
            }
          }

          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
                backgroundColor: buttonColor,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: isAnswered ? null : () => checkAnswer(index),
              child: Text(
                questions[currentQuestion]['options'][index],
                style: const TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),
          );
        },
      ),
    );
  }
}
