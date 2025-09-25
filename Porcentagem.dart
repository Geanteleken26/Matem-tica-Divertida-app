import 'package:flutter/material.dart';

class Porcentagem extends StatelessWidget {
  const Porcentagem({super.key});

  @override
  Widget build(BuildContext context) {
    // Usamos o TextStyle para padronizar a aparência dos textos
    const TextStyle estiloTitulo = TextStyle(
      fontSize: 22,
      fontWeight: FontWeight.bold,
      color: Colors.blueAccent,
    );
    const TextStyle estiloSubtitulo = TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.bold,
      color: Colors.black87,
    );
    const TextStyle estiloCorpo = TextStyle(
      fontSize: 16,
      height: 1.5, // Melhora a legibilidade do texto
    );

    return OrientationBuilder(
      builder: (context, orientation) {

        return Scaffold(
          backgroundColor: Color(0xFFFEDA24),

          appBar: AppBar(

                title: const Text('📘 Guia de Porcentagem'),
                centerTitle: true,
                backgroundColor: Colors.deepOrangeAccent,
              ),
              // --- CORREÇÃO 2: Corpo Rolável e Estruturado ---
              // Usamos SingleChildScrollView para permitir que o usuário role a tela
              // e veja todo o conteúdo, não importa o tamanho da tela do celular.
              body: const SingleChildScrollView(
                // Adicionamos um Padding para dar um respiro nas bordas
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  // Usamos uma Coluna para organizar os textos verticalmente
                  child: Column(
                    // Alinha todo o texto à esquerda
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // --- CORREÇÃO 3: Conteúdo dividido em múltiplos Widgets ---
                      // Dividimos o texto gigante em vários widgets Text para
                      // facilitar a leitura, o estilo e a manutenção.
                      Text('🧩 O que é Porcentagem?', style: estiloTitulo),
                      SizedBox(height: 8),
                      Text(
                        'Porcentagem é uma maneira de mostrar quantas partes de 100 algo representa. O símbolo % significa "por cento", ou seja, "de cada 100".',
                        style: estiloCorpo,
                      ),
                      SizedBox(height: 24),

                      Text('👉 Pense assim:', style: estiloSubtitulo),
                      SizedBox(height: 8),
                      Text(
                        'Imagine uma pizza dividida em 100 fatias.\n\n'
                            '• Se você comer 25 fatias, comeu 25% da pizza.\n'
                            '• Se alguém comer 50 fatias, comeu 50%, ou seja, metade da pizza.',
                        style: estiloCorpo,
                      ),
                      SizedBox(height: 24),

                      Text('💡 Por que usamos porcentagem?',
                          style: estiloSubtitulo),
                      SizedBox(height: 8),
                      Text(
                        'Porque é mais fácil comparar as coisas com uma base comum. Com porcentagem, não importa se estamos falando de notas, dinheiro ou estatísticas — tudo vira “partes de 100”.',
                        style: estiloCorpo,
                      ),
                      SizedBox(height: 24),

                      Text(
                          '✏️ Como calcular porcentagem?', style: estiloTitulo),
                      SizedBox(height: 16),

                      Text(
                          '1. Quanto é X% de um número?',
                          style: estiloSubtitulo),
                      Text('Fórmula: (porcentagem × valor) ÷ 100',
                          style: estiloCorpo),
                      SizedBox(height: 8),
                      Text(
                          'Exemplo: Quanto é 20% de 150?\n→ 20 × 150 ÷ 100 = 30',
                          style: estiloCorpo),
                      SizedBox(height: 24),

                      Text('2. Qual porcentagem um número representa?',
                          style: estiloSubtitulo),
                      Text(
                          'Fórmula: (parte ÷ total) × 100', style: estiloCorpo),
                      SizedBox(height: 8),
                      Text(
                          'Exemplo: Você acertou 18 de 20 questões. Qual o percentual?\n→ (18 ÷ 20) × 100 = 90%',
                          style: estiloCorpo),
                      SizedBox(height: 24),

                      Text('🎮 Analogias para facilitar', style: estiloTitulo),
                      SizedBox(height: 16),
                      Text(
                        '🎂 Porcentagem é como dividir um bolo:\n'
                            '• 10% é como pegar 10 pedaços de 100.\n'
                            '• 50% é metade do bolo.\n'
                            '• 1% é só um pedacinho.',
                        style: estiloCorpo,
                      ),
                      SizedBox(height: 24),

                      Text('🏁 Conclusão', style: estiloTitulo),
                      SizedBox(height: 8),
                      Text(
                        'A porcentagem é uma ferramenta poderosa e fácil de entender para calcular descontos, entender notas e comparar dados no dia a dia.',
                        style: estiloCorpo,
                      ),
                    ],
                  ),
                ),
              ),




        );

      }

    );


  }
}


