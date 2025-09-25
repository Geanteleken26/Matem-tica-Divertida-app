// Arquivo: MemoriaGeoJogo.dart (ou o nome que você usou)
// VERSÃO CORRIGIDA E PRONTA PARA SER USADA COMO PÁGINA

import 'package:flutter/material.dart';

// 1. Constantes para strings e cores
class AppConstants {
  static const String appTitle = 'Quiz sobre Porcentagem';
  static const int totalLives = 3;
  static const Duration fadeDuration = Duration(milliseconds: 400);
}

// A classe QuizPage é a única coisa que precisamos exportar
class Porcentagemjogo extends StatefulWidget {
  const Porcentagemjogo ({super.key});

  @override
  State<Porcentagemjogo> createState() => _PorcentagemJogo();
}

class _PorcentagemJogo extends State<Porcentagemjogo>
    with SingleTickerProviderStateMixin {
  // ... todo o resto do seu código do QuizPage permanece exatamente igual ...
  // (checkAnswer, _showEndDialog, build, _buildHeader, etc.)

  int currentQuestion = 0;
  int lives = AppConstants.totalLives;

  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  final List<Map<String, dynamic>> questions = [
    {
      'question': 'Uma camiseta custava R\$50,00 e está com 20% de desconto. Quanto você paga??',
      'options': ['A) R\$30,00', 'B) R\$40,00', 'C) R\$45,00'],
      'answer': 1
    },
    {
      'question': 'Um aluno acertou 18 de 20 questões. Qual a porcentagem de acertos?',
      'options': ['A) 90%', 'B) 85%', 'C) 95%'],
      'answer': 0
    },
    {
      'question': 'Um produto custa R\$100,00. Aumenta 10% e depois diminui 10%. Qual é o preço final?',
      'options': ['A) R\$100,00', 'B) R\$99,00', 'C) R\$110,00'],
      'answer': 1
    },
    // ... (o restante da sua lista de perguntas)
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
        vsync: this, duration: AppConstants.fadeDuration);
    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void checkAnswer(int selectedIndex) {
    if (selectedIndex == questions[currentQuestion]['answer']) {
      if (currentQuestion < questions.length - 1) {
        setState(() {
          currentQuestion++;
        });
        _controller.forward(from: 0); // Reinicia a animação para a nova pergunta
      } else {
        _showEndDialog(true);
      }
    } else {
      setState(() {
        lives--;
      });
      if (lives <= 0) {
        _showEndDialog(false);
      }
    }
  }

  void _showEndDialog(bool won) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: Text(won ? 'Parabéns!' : 'Fim de Jogo'),
        content: Text(won
            ? 'Você completou o quiz com sucesso!'
            : 'Você perdeu todas as vidas.'),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                currentQuestion = 0;
                lives = AppConstants.totalLives; // Usa a constante
              });
              Navigator.of(context).pop();
              _controller.forward(from: 0); // Reinicia a animação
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
      appBar: AppBar(
        title: const Text(AppConstants.appTitle),
        centerTitle: true,
        backgroundColor: Colors.amber[200],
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
          color: Colors.blueAccent,
          backgroundColor: Colors.deepPurple.shade100,
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            lives,
                (index) => const Icon(Icons.favorite, color: Colors.red, size: 28),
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
    return Column(
      children: List.generate(
        (questions[currentQuestion]['options'] as List).length,
            (index) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              minimumSize: const Size.fromHeight(50),
              backgroundColor: Colors.orangeAccent,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () => checkAnswer(index),
            child: Text(
              questions[currentQuestion]['options'][index],
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ),
      ),
    );
  }
}