// lib/pages/games_page.dart
// VERSÃO CORRIGIDA COM NAVEGAÇÃO

import 'package:app_de_matematica/PorcentagemJogo.dart';
import 'package:app_de_matematica/Trigonometria.dart';
import 'package:flutter/material.dart';
// 1. IMPORTAÇÃO CORRETA DO ARQUIVO DO JOGO
import 'MemoriaGeoJogo.dart'; // Ajuste o caminho se sua pasta for diferente
import 'NotacaoCientificaJogo.dart';
import 'TrigonometriaJogo.dart';


class GamesPage extends StatelessWidget {
  const GamesPage({super.key});

  // Widget reutilizável melhorado para aceitar uma ação de clique
  Widget _buildGameRow(BuildContext context, {required String title, required VoidCallback onTapAction}) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      elevation: 4.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
        leading: const Icon(
          Icons.gamepad_outlined,
          color: Colors.blueAccent,
          size: 32,
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        trailing: const Icon(Icons.play_circle_fill, size: 24, color: Colors.green),
        // 2. AÇÃO DE CLIQUE QUE VEM COMO PARÂMETRO
        onTap: onTapAction,
      ),
    );
  }

  @override
  Widget build(BuildContext context) { // widget construtor
    return OrientationBuilder(
      builder: (context, orientation) {
        return ListView(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 16.0),
              child: Text(
                'Aprenda Jogando!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey.shade700,
                ),
              ),
            ),

            // 3. LÓGICA DE NAVEGAÇÃO PARA O JOGO ESPECÍFICO
            _buildGameRow(
                context,
                title: 'Jogo da Memória Geométrica',
                onTapAction: () {
                  // Navega para a página do Quiz quando o card for clicado
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const Memoriageojogo()),
                  );
                }
            ),

            _buildGameRow(
                context,
                title: 'Notação Científica',
                onTapAction: () {
                  // Navega para a página do Quiz quando o card for clicado
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const Notacaocientificajogo()),
                  );
                }
            ),


            _buildGameRow(
                context,
                title: 'Porcentagem',
                onTapAction: () {
                  // Navega para a página do Quiz quando o card for clicado
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const Porcentagemjogo()),
                  );
                }
            ),

            _buildGameRow(
                context,
                title: 'Trigonometria',
                onTapAction: () {
                  // Navega para a página do Quiz quando o card for clicado
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const Trigonometriajogo()),
                  );
                }
            ),


          ],
        );
      },
    );
  }
}