import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [



          Icon(Icons.school, size: 120, color: Colors.blueAccent),
          SizedBox(height: 24),
          Text(
            'Bem-vindo(a) ao Matemática Divertida!',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.blueGrey),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 16),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 32.0),
            child: Text(
              'Explore conteúdos, jogue e receba lembretes para aprimorar seus conhecimentos!',
              style: TextStyle(fontSize: 24, color: Colors.green),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}