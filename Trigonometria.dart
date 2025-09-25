import 'package:flutter/material.dart';

/// Estilos organizados como constantes (reutilizáveis)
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
  height: 1.5,
);

class Trigonometria extends StatelessWidget {
  const Trigonometria({super.key});

  @override
  Widget build(BuildContext context) {
    return OrientationBuilder(
      builder: (context, orientation) {
        final bool isPortrait = orientation == Orientation.portrait;

        return Scaffold(
          backgroundColor: Color(0xFFFEDA24),
          appBar: AppBar(
            title: const Text('📘 Guia da Trigonometria'),
            centerTitle: true,
            backgroundColor: Colors.blueAccent,
          ),
          body: SingleChildScrollView(

            child: Padding(
              padding: EdgeInsets.all(isPortrait ? 16.0 : 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Trigonometria divertida (pra quem curte games, rolê no campo e um bom gol) 🎮⚽🌽', style: estiloTitulo),
                  const SizedBox(height: 12),

                  Text(
                    'E aí! Vamos conversar sobre trigonometria como se fosse papo entre amigos: sem enrolação, com exemplos que a galera entende — videogame, música, esportes e até coisas do sítio. '
                        'Trigonometria é a parte da matemática que fala sobre ângulos e comprimentos em triângulos (principalmente triângulos retângulos). É tipo a “arte de medir o que não dá pra encostar” — como a altura de uma árvore sem subir nela. 😉',
                    style: estiloCorpo,
                  ),
                  const SizedBox(height: 16),

                  Text('O básico — quem é quem no triângulo', style: estiloSubtitulo),
                  const SizedBox(height: 8),
                  Text(
                    'Num triângulo retângulo temos:\n\n'
                        '• Hipotenusa: o lado mais comprido (o “chefe”), sempre oposto ao ângulo reto (90°).\n'
                        '• Cateto oposto: fica em frente ao ângulo que você está olhando.\n'
                        '• Cateto adjacente: fica ao lado do ângulo (mas não é a hipotenusa).\n\n'
                        'E as três funções que todo mundo vê por aí:\n'
                        'Seno (sen) = cateto oposto ÷ hipotenusa\n'
                        'Cosseno (cos) = cateto adjacente ÷ hipotenusa\n'
                        'Tangente (tg) = cateto oposto ÷ cateto adjacente\n\n'
                        'Memorizou? Um truque clássico: SOH-CAH-TOA (cada pedaço lembra uma fórmula).',
                    style: estiloCorpo,
                  ),
                  const SizedBox(height: 16),

                  Text('Por que isso importa no dia a dia? Dois exemplos reais', style: estiloSubtitulo),
                  const SizedBox(height: 8),
                  Text(
                    '• Medir a altura de uma árvore no sítio (exemplo rural): você não precisa subir na árvore. Basta medir a distância até ela e usar um app que diga o ângulo entre o chão e a linha de visão até o topo. Com isso a trigonometria (tg) calcula a altura.\n\n'
                        '• Montar uma rampa de skate / terraformar um canteiro (exemplo esporte/obra): se você quer uma rampa com inclinação segura (digamos 25°), trigonometria diz quanto sobe a rampa para cada metro de extensão. Isso ajuda a cortar madeira certo ou definir o ângulo do piso na reforma.\n\n'
                        'Bônus: em games de tiro, ajustar o ângulo do projétil pra acertar um inimigo longe envolve trigonometria/física; em som ao vivo, angulação de caixas de som usa trig pra espalhar som pra plateia.',
                    style: estiloCorpo,
                  ),
                  const SizedBox(height: 16),

                  Text('Exemplo resolvido — passo a passo (tipo tutorial de quest) 🌳', style: estiloSubtitulo),
                  const SizedBox(height: 8),
                  Text(
                    'Problema: Você está no quintal e quer saber a altura de um pé de eucalipto. A partir de um ponto no solo, você mede 15,0 m até a base da árvore. '
                        'Com um app de nível/ângulo, a linha até o topo forma um ângulo de 30° com o chão. Seus olhos estão a 1,50 m do chão. Qual a altura total da árvore?',
                    style: estiloCorpo,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Solução — passo a passo:\n\n'
                        '1) Identifique o triângulo: adjacente = 15,0 m (distância horizontal), ângulo = 30°, o que queremos é o cateto oposto.\n'
                        '2) Use tangente: tg(θ) = oposto / adjacente → oposto = tg(30°) × 15,0\n'
                        '3) Valor: tg(30°) ≈ 0,57735\n'
                        '4) Cálculo: oposto ≈ 0,57735 × 15,0 = 8,66025 m\n'
                        '5) Some a altura dos olhos: altura total = 8,66025 + 1,50 = 10,16025 m\n'
                        'Arredondando para duas casas decimais: 10,16 m. ✅',
                    style: estiloCorpo,
                  ),
                  const SizedBox(height: 16),

                  Text('Um exercício pra você tentar (sem olhar a resposta ainda!) 🎯', style: estiloSubtitulo),
                  const SizedBox(height: 8),
                  Text(
                    'Desafio: Você está a 12,0 m da base de um moinho e usa um app que indica o ângulo até o topo como 37°. Seus olhos estão a 1,40 m do chão. Qual é a altura total do moinho?\n'
                        'Dica: use tg(37°) ≈ 0,75355 → oposto = tg × adjacente; depois some a altura dos olhos.',
                    style: estiloCorpo,
                  ),
                  const SizedBox(height: 16),

                  Text('Truques rápidos (cheat-sheet)', style: estiloSubtitulo),
                  const SizedBox(height: 8),
                  Text(
                    '• sin 30° = 0,5\n'
                        '• cos 30° ≈ 0,86603\n'
                        '• tg 30° ≈ 0,57735\n'
                        '• sin 45° = cos 45° ≈ 0,70711\n'
                        '• tg 45° = 1\n\n'
                        'Identifique sempre:\n'
                        'Qual é o ângulo que você conhece? Qual lado quer achar (oposto/adjacente/hipotenusa)? Escolha SEN / COS / TG conforme a definição.',
                    style: estiloCorpo,
                  ),
                  const SizedBox(height: 16),

                  Text('Dicas extras (para agilizar no campo e no jogo)', style: estiloSubtitulo),
                  const SizedBox(height: 8),
                  Text(
                    '• Use apps de nível/ângulo e calcule a tg direto no celular para evitar arredondamentos manuais.\n'
                        '• Quando possível, meça duas distâncias (em pontos diferentes) e confira consistência (verifica erro de medição).\n'
                        '• Para pequenas medições, dois algarismos decimais (ex.: 0,01 m) costumam ser suficientes.\n'
                        '• Se trabalhar com funções trigonométricas em código, lembre-se: funções de trig em muitas APIs usam radianos (converter graus → radianos).',
                    style: estiloCorpo,
                  ),
                  const SizedBox(height: 16),

                  Text('Desafios extras', style: estiloSubtitulo),
                  const SizedBox(height: 8),
                  Text('1) (Desafio do moinho — seu exercício) Distância = 12,0 m, ângulo = 37°, olhos = 1,40 m. Qual a altura total?', style: estiloCorpo),
                  const SizedBox(height: 6),
                  Text('2) Você está a 20,0 m de um prédio; o ângulo até o topo é 40°; seus olhos estão a 1,60 m. Qual a altura total do prédio?', style: estiloCorpo),
                  const SizedBox(height: 6),
                  Text('3) Se a hipotenusa mede 10,0 m e o ângulo conhecido é 30°, qual o cateto adjacente? (use cos 30° ≈ 0,86603)', style: estiloCorpo),
                  const SizedBox(height: 16),

                  ExpansionTile(
                    title: Text('Respostas (toque para revelar)', style: estiloSubtitulo),
                    children: [
                      ListTile(
                        title: Text(
                          '1) tg(37°) ≈ 0,75355 → oposto ≈ 0,75355 × 12,0 = 9,04265 m → altura total ≈ 9,04265 + 1,40 = 10,44265 m → arredondando: 10,44 m',
                          style: estiloCorpo,
                        ),
                      ),
                      ListTile(
                        title: Text(
                          '2) tg(40°) ≈ 0,83910 → oposto ≈ 0,83910 × 20,0 = 16,78199 m → altura total ≈ 16,78199 + 1,60 = 18,38199 m → arredondando: 18,38 m',
                          style: estiloCorpo,
                        ),
                      ),
                      ListTile(
                        title: Text(
                          '3) cateto adjacente = cos(30°) × hipotenusa ≈ 0,86603 × 10,0 = 8,66025 m → arredondando: 8,66 m',
                          style: estiloCorpo,
                        ),
                      ),
                      const Divider(),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                        child: Text(
                          'Fechamento: a trigonometria te dá superpoderes práticos: medir sem subir, desenhar rampas que não quebram e ajustar som/mira com precisão. Treine com medidas reais e use a calculadora para confirmar. Bons estudos! 🚀',
                          style: estiloCorpo,
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
