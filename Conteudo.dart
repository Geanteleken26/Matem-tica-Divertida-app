// lib/pages/content_page.dart (ARQUIVO ATUALIZADO)
// Este é o seu arquivo, agora com a lógica de navegação.

 // <-- Adicione este import
import 'package:app_de_matematica/FuncaoGeometrica.dart';
import 'package:app_de_matematica/Funcao.dart';
import 'package:app_de_matematica/NotacaoCientifica.dart';

import 'Porcentagem.dart';
import 'package:flutter/material.dart';// <-- Adicione este import
import 'ProgressaoAritimetica.dart';
import 'Equacao1Grau.dart';
import 'Trigonometria.dart';
import 'AnaliseCombinatoriaSimples.dart';



class ContentPage extends StatelessWidget {
  const ContentPage({super.key});

  // --- MÉTODO ATUALIZADO ---
  // Adicionamos um parâmetro 'destinationPage' para definir a tela de destino.
  Widget _buildContentRow(
      BuildContext context, {
        required IconData icon,
        required String title,
        required Widget destinationPage, // O widget da página para a qual navegar
      }) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      elevation: 4.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
        leading: Icon(icon, color: Colors.blueAccent, size: 32),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        onTap: () {
          // --- LÓGICA DE NAVEGAÇÃO ---
          // Ao tocar, o app navega para a página de destino especificada.
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => destinationPage),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.only(top: 20.0),
      children: [
        const Text('Escolha Seu Conteúdo.', style: TextStyle(color: Colors.black), textAlign: TextAlign.center,),
        const SizedBox(height: 18),

        const Text('Dica: Escolha um Momento Ideal e um Ambiente Livre de Distrações ', style: TextStyle(color: Colors.green), textAlign: TextAlign.center,),
        const SizedBox(height: 16),
        // Cada linha agora chama a página correspondente
        _buildContentRow(
          context,
          icon: Icons.show_chart,
          title: 'Função Geométrica',
          destinationPage: const FuncaoGeometrica(),
        ),
        _buildContentRow(
          context,
          icon: Icons.trending_up,
          title: 'Progressão Aritmética',
          destinationPage: const Progressaoaritimetica(),
        ),
        _buildContentRow(
          context,
          icon: Icons.percent,
          title: 'Porcentagem',
          destinationPage: const Porcentagem(), // Usando a página que já corrigimos
        ),
        _buildContentRow(
          context,
          icon: Icons.trending_up,
          title: 'Função',
          destinationPage: const Funcao(),
        ),
        _buildContentRow(
        context,
        icon: Icons.trending_up,
        title: 'Notação Científica',
        destinationPage: const NotacaoCientifica(),
        ),
        _buildContentRow(
        context,
        icon: Icons.trending_up,
        title: 'Equação do 1° Grau',
        destinationPage: const Equacao1Grau(),

        ),
        _buildContentRow(
        context,
        icon: Icons.trending_up,
        title: 'Equação do 2° Grau',
        destinationPage: const Equacao1Grau(),
        ),
        _buildContentRow(
        context,
        icon: Icons.trending_up,
        title: 'Trigonometria',
        destinationPage: const Trigonometria(),
        ),
        _buildContentRow(
        context,
        icon: Icons.trending_up,
        title: 'Análise Combinatória Simples',
        destinationPage: const AnaliseCombinatoriaSimples(),
        ),

      ],
    );
  }
}







