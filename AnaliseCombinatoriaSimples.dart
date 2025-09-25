import 'package:flutter/material.dart';

class AnaliseCombinatoriaSimples extends StatelessWidget {
  const AnaliseCombinatoriaSimples({super.key});

  // Estilos reutilizáveis
  static const TextStyle estiloTitulo = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: Colors.blueAccent,
  );
  static const TextStyle estiloSubtitulo = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: Colors.black87,
  );
  static const TextStyle estiloCorpo = TextStyle(
    fontSize: 16,
    height: 1.5,
  );
  static const TextStyle estiloDica = TextStyle(
    fontSize: 15,
    fontStyle: FontStyle.italic,
    color: Colors.black54,
  );

  @override
  Widget build(BuildContext context) {
    return OrientationBuilder(builder: (context, orientation) {
      final bool isLandscape = orientation == Orientation.landscape;
      final double padding = isLandscape ? 24.0 : 16.0;

      return Scaffold(
        backgroundColor:  Color(0xFFFEDA24),
        appBar: AppBar(
          title: const Text('📘 Guia da Análise Combinatória'),
          centerTitle: true,
          backgroundColor: Colors.deepOrangeAccent,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(padding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Análise Combinatória Simples 🚀', style: estiloTitulo),
                const SizedBox(height: 12),

                const Text(
                  'Matemática é como aquele amigo que sempre diz:\n“E se a gente fizesse de outro jeito?”\n'
                      'A Análise Combinatória responde justamente isso: de quantas formas diferentes uma coisa pode acontecer.',
                  style: estiloCorpo,
                ),
                const SizedBox(height: 16),

                const Text('Os três poderes da Combinatória 💪', style: estiloSubtitulo),
                const SizedBox(height: 8),

                const Text('Princípio Fundamental da Contagem (Regra do Produto)', style: estiloSubtitulo),
                const SizedBox(height: 6),
                const Text(
                  'Se você tem várias escolhas em sequência, basta multiplicar. '
                      'Por exemplo: se há 4 opções de skin e 3 armas, o total de combinações é 4 × 3 = 12.',
                  style: estiloCorpo,
                ),
                const SizedBox(height: 12),

                const Text('Permutação / Arranjo (ordem importa)', style: estiloSubtitulo),
                const SizedBox(height: 6),
                const Text(
                  'Quando a ordem faz diferença, cada posição é uma escolha que reduz as opções seguintes.\n'
                      'Exemplo TikTok: 5 músicas disponíveis; você escolhe 3 em sequência → 5 × 4 × 3 = 60 sequências.',
                  style: estiloCorpo,
                ),
                const SizedBox(height: 12),

                const Text('Combinação (ordem NÃO importa)', style: estiloSubtitulo),
                const SizedBox(height: 6),
                const Text(
                  'Quando só interessa o grupo e não a ordem, usamos combinações.\n'
                      'Fórmula: C(n, k) = n! / (k! × (n - k)!)\n'
                      'Leia: o número de maneiras de escolher k itens dentre n, sem considerar ordem.',
                  style: estiloCorpo,
                ),
                const SizedBox(height: 12),

                const Text('Exemplos extras (pra fixar de vez)', style: estiloSubtitulo),
                const SizedBox(height: 8),

                const Text('🍿 Cinema com amigos', style: estiloSubtitulo),
                const SizedBox(height: 6),
                const Text(
                  'Você e mais 9 amigos (total = 10). Camarote tem 4 lugares. Ordem não importa → C(10,4) = 210.\n'
                      'Ou seja: 210 jeitos diferentes de brigar por pipoca. 🍿😂',
                  style: estiloCorpo,
                ),
                const SizedBox(height: 10),

                const Text('🎮 Time no game online', style: estiloSubtitulo),
                const SizedBox(height: 6),
                const Text(
                  'Tem 8 personagens e precisa montar um time com 3 em ordem (ataque, defesa, cura):\n'
                      '8 × 7 × 6 = 336 times possíveis.',
                  style: estiloCorpo,
                ),
                const SizedBox(height: 10),

                const Text('🌽 Feira da roça', style: estiloSubtitulo),
                const SizedBox(height: 6),
                const Text(
                  '4 tipos de pamonha × 3 tipos de suco → 4 × 3 = 12 combos diferentes.',
                  style: estiloCorpo,
                ),
                const SizedBox(height: 16),

                const Text('Exercício resolvido (bem detalhado)', style: estiloSubtitulo),
                const SizedBox(height: 8),
                const Text(
                  'Problema: Uma escola precisa escolher 2 representantes entre 6 alunos. Ordem não importa.\n'
                      'Usamos combinação: C(6,2) = 6! / (2! × 4!)\n\n'
                      'Passo a passo:\n'
                      '6! = 720\n'
                      '2! = 2\n'
                      '4! = 24\n\n'
                      'C(6,2) = 720 / (2 × 24) = 720 / 48 = 15.\n'
                      'Resposta: 15 duplas possíveis. (E sempre tem uma dupla que cola na prova 😅)',
                  style: estiloCorpo,
                ),
                const SizedBox(height: 16),

                const Text('Exercícios para você tentar (faça sem olhar as respostas)', style: estiloSubtitulo),
                const SizedBox(height: 8),
                const Text(
                  '1) Numa playlist com 7 músicas, você quer escolher 4:\n'
                      '   a) Se a ordem importar, quantas sequências existem?\n'
                      '   b) Se a ordem NÃO importar, quantas combinações existem?\n\n'
                      '2) Numa fazenda, há 5 cavalos e o vaqueiro quer escolher 3 para a corrida:\n'
                      '   a) Se a ordem de largada importar, quantas possibilidades existem?\n'
                      '   b) Se a ordem não importar, quantas combinações existem?\n',
                  style: estiloCorpo,
                ),
                const SizedBox(height: 12),

                const Text('Dicas extras (pra não esquecer)', style: estiloSubtitulo),
                const SizedBox(height: 8),
                const Text(
                  '• Sempre pergunte: "a ordem importa?" → sim = arranjo/permutação, não = combinação.\n'
                      '• Desenhe uma árvore simples quando a contagem parecer confusa.\n'
                      '• Use regra do produto para problemas em sequência (multiplica tudo).\n'
                      '• Fique de olho no fatorial (n!) — cresce rápido; calcule passo a passo quando possível.',
                  style: estiloCorpo,
                ),
                const SizedBox(height: 16),

                const Text('Desafios extras 🎯', style: estiloSubtitulo),
                const SizedBox(height: 8),
                const Text(
                  'Desafio A: Numa playlist com 7 músicas, escolher 4.\n'
                      'Desafio B: Fazenda com 5 cavalos, escolher 3.\n'
                      'Desafio C (bônus): Na cozinha, 6 temperos distintos; quantos pares de temperos (ordem não importa) dá para formar?',
                  style: estiloCorpo,
                ),
                const SizedBox(height: 16),

                const Divider(),
                const SizedBox(height: 8),

                const Text('Respostas', style: estiloSubtitulo),
                const SizedBox(height: 8),
                const Text(
                  'Playlist (7, escolher 4):\n'
                      ' a) ordem importa → 7 × 6 × 5 × 4 = 840 sequências.\n'
                      ' b) ordem NÃO importa → C(7,4) = 35.\n\n'
                      'Fazenda (5, escolher 3):\n'
                      ' a) ordem importa → 5 × 4 × 3 = 60.\n'
                      ' b) ordem NÃO importa → C(5,3) = 10.\n\n'
                      'Cozinha (6 temperos, pares): C(6,2) = 15 pares.',
                  style: estiloCorpo,
                ),

              ],
            ),
          ),
        ),
      );
    });
  }
}
