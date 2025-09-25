import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class FuncaoGeometrica extends StatelessWidget {
  const FuncaoGeometrica({super.key});

  @override
  Widget build(BuildContext context) {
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

    return OrientationBuilder(
      builder: (context, orientation) {
        return Scaffold(
          backgroundColor: Color(0xFFFEDA24),
          appBar: AppBar(
            title: const Text('📘 Guia de Função Geométrica \n'),
            centerTitle: true,
            backgroundColor: Colors.deepOrangeAccent,
          ),
          body: const SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('🧩 O que é Função Geométrica? \n',
                      style: estiloTitulo),
                  SizedBox(height: 8),
                  Text(
                    'Função geométrica é quando usamos uma fórmula para relacionar grandezas em figuras, formas ou situações do dia a dia ligadas à geometria. '
                        'Ela conecta números com medidas como áreas, perímetros e volumes.',
                    style: estiloCorpo,
                  ),
                  SizedBox(height: 24),

                  Text('👉 Exemplo do futebol:',
                      style: estiloSubtitulo),
                  Text(
                    'Quando um jogador bate um escanteio, a trajetória da bola pode ser descrita por uma função. '
                        'Na prática, o “desenho” do arco que a bola faz no ar é um modelo de função geométrica!',
                    style: estiloCorpo,
                  ),
                  SizedBox(height: 17),

                  Text('🔹 Estrutura da Função Geométrica \n',
                      style: estiloSubtitulo),
                  Text(
                    'De modo geral, podemos ter expressões como:\n'
                        'y = f(x)\n'
                        'Onde:\n'
                        '• x → é a variável independente (o valor que escolhemos, como o raio ou a altura).\n'
                        '• f(x) → é o valor que resulta, como área, perímetro ou volume.',
                    style: estiloCorpo,
                  ),
                  SizedBox(height: 11),

                  Text('💡 Onde usamos isso? \n',
                      style: estiloSubtitulo),
                  Text(
                    '• Na agricultura: calcular a área de um terreno para plantar milho.\n'
                        '• No cinema: pensar no telão retangular e calcular sua área.\n'
                        '• No futebol: saber o espaço ocupado por um gramado oficial.\n',
                    style: estiloCorpo,
                  ),

                  SizedBox(height: 11),
                  Text('✅ Caso 1 – Área do Círculo',
                      style: estiloTitulo),
                  Text(
                    'A função é A(r) = π·r².\n'
                        'Exemplo: se o raio do círculo é 7 m, a área é:\n'
                        'A(7) = 3,14 × 7² = 153,86 m².\n'
                        'É como calcular a área do círculo formado por uma roda de trator!',
                    style: estiloCorpo,
                  ),
                  SizedBox(height: 11),

                  Text('✅ Caso 2 – Volume do Paralelepípedo',
                      style: estiloTitulo),
                  Text(
                    'A função é V(a,b,c) = a·b·c.\n'
                        'Exemplo: uma caixa de madeira com 2 m de altura, 3 m de largura e 4 m de comprimento.\n'
                        'V = 2 × 3 × 4 = 24 m³.\n'
                        'Ou seja, caberia MUITO milho dentro dessa caixa! 🌽',
                    style: estiloCorpo,
                  ),
                  SizedBox(height: 11),

                  Text('🔹 Operações Comuns \n', style: estiloTitulo),
                  Text(
                    '➕ e ➖ Somar ou subtrair áreas/volumes.\n'
                        '✖️ Multiplicar quando se repetem medidas em escalas.\n'
                        '➗ Dividir para calcular proporções.\n',
                    style: estiloCorpo,
                  ),
                  SizedBox(height: 12),

                  Text('🔹 Analogias para Entender Melhor\n',
                      style: estiloTitulo),
                  Text(
                    '👉 Pense na função geométrica como uma “receita de bolo”: você coloca ingredientes (valores de x) '
                        'e a receita devolve o resultado pronto (área, volume, perímetro).\n\n'
                        '👉 É como no cinema: você escolhe o ingresso (x) e o sistema já mostra sua poltrona (f(x)).\n',
                    style: estiloCorpo,
                  ),
                  SizedBox(height: 12),

                  Text('🔹 Exercícios para Praticar\n',
                      style: estiloSubtitulo),
                  Text(
                    '1) Calcule a área de um círculo com raio de 14 m.\n'
                        '2) Qual o volume de uma caixa com dimensões 5 m × 2 m × 3 m?\n'
                        '3) Se um campo de futebol mede 100 m × 70 m, qual a área total?\n',
                    style: estiloCorpo,
                  ),
                  SizedBox(height: 14),

                  Text('🔹 Gabarito (para conferir depois de tentar)',
                      style: estiloSubtitulo),
                  Text(
                    '1) A = π·r² = 3,14 × 14² = 615,44 m².\n'
                        '2) V = a·b·c = 5 × 2 × 3 = 30 m³.\n'
                        '3) Área = base × altura = 100 × 70 = 7000 m².\n',
                    style: estiloCorpo,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

