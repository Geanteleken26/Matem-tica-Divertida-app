import 'package:flutter/material.dart';


class Equacao1Grau extends StatelessWidget {
  const Equacao1Grau ({super.key});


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
            title: const Text('🌟 Equações do 1º Grau'),
            centerTitle: true,
            backgroundColor: Colors.deepOrangeAccent,
          ),
          body: const SingleChildScrollView(
            // Adicionamos um Padding para dar um respiro nas bordas
            child: Padding(
              padding: EdgeInsets.all(16.0),
              // Usamos uma Coluna para organizar os textos verticalmente
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '🌟 Equações do 1º Grau – Desvendando o mistério!',
                    style: estiloTitulo,
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Oi, jovem matemático(a)! 👋\n'
                        'Já pensou que resolver uma equação do 1º grau é como desarmar uma bomba de enigmas?  💣\n'
                        'Calma, não vai explodir nada! 😅 Mas, se você seguir os passos certos, chega no resultado rapidinho.',
                    style: estiloCorpo,
                  ),
                  SizedBox(height: 16),

                  Text('🔎 O que é uma equação do 1º grau?', style: estiloTitulo),
                  SizedBox(height: 8),
                  Text(
                    'É uma expressão matemática que tem a forma:\n\n'
                        'ax + b = 0\n\n'
                        'a → é o número que multiplica o x (e precisa ser diferente de zero);\n'
                        'b → é um número qualquer;\n'
                        'x → é o grande mistério que precisamos descobrir!',
                    style: estiloCorpo,
                  ),
                  SizedBox(height: 16),

                  Text('Exemplo clássico:', style: estiloSubtitulo),
                  SizedBox(height: 8),
                  Text(
                    '2x + 3 = 7\n\n'
                        'Objetivo: descobrir o valor de x que torna a igualdade verdadeira.',
                    style: estiloCorpo,
                  ),
                  SizedBox(height: 8),

                  Text('🎯 Passo a passo para resolver', style: estiloTitulo),
                  SizedBox(height: 8),
                  Text(
                    'Pensa assim: o x está “preso” e a gente precisa libertá-lo. '
                        'Como? Fazendo as operações contrárias, até ele ficar sozinho.',
                    style: estiloCorpo,
                  ),
                  SizedBox(height: 8),

                  Text('Exemplo 1 — resolução passo a passo:', style: estiloSubtitulo),
                  SizedBox(height: 8),
                  Text(
                    '2x + 3 = 7\n\n'
                        '👉 Passo 1: tiro o +3 do lado do x.\n'
                        '2x = 7 − 3 → 2x = 4\n\n'
                        '👉 Passo 2: divido por 2.\n'
                        'x = 4 ÷ 2 → x = 2\n\n'
                        'Pronto! O mistério foi resolvido. 🔓',
                    style: estiloCorpo,
                  ),
                  SizedBox(height: 16),

                  Text('😂 Um exemplo com humor', style: estiloTitulo),
                  SizedBox(height: 8),
                  Text(
                    'Imagina que você está numa lanchonete.\n\n'
                        'Um sanduíche custa x reais.\n'
                        'Você comprou 2 sanduíches e ainda pediu uma batata de R\$ 5.\n'
                        'No final, pagou R\$ 25.\n\n'
                        'A equação é:\n'
                        '2x + 5 = 25\n\n'
                        'Resolvendo:\n'
                        '2x = 25 − 5 → 2x = 20\n'
                        'x = 20 ÷ 2 → x = 10\n\n'
                        'Ou seja: cada sanduíche custa R\$ 10,00. 🍔💸\n'
                        '(Avisa o dono da lanchonete que tá caro, hein? 😂)',
                    style: estiloCorpo,
                  ),
                  SizedBox(height: 16),

                  Text('🕹️ Um desafio pra você', style: estiloTitulo),
                  SizedBox(height: 8),
                  Text(
                    'Resolva essa:\n'
                        '“Você comprou 3 ingressos de cinema (cada um custando x reais) e gastou ainda R\$ 12 na pipoca. No total, pagou R\$ 60.”\n\n'
                        'A equação é:\n'
                        '3x + 12 = 60\n\n'
                        '👉 Qual é o valor de x?\n\n'
                        '(Dica: é menos do que um ingresso de show, e mais do que uma coxinha na cantina 😅)',
                    style: estiloCorpo,
                  ),
                  SizedBox(height: 24),

                  Text('🏁 Conclusão', style: estiloTitulo),
                  SizedBox(height: 8),
                  Text(
                    'Resolver equações do 1º grau é só aplicar operações inversas com calma: '
                        'somar/subtrair e dividir. Pratique com problemas do dia a dia — a matemática está por toda parte!',
                    style: estiloCorpo,
                  ),
                  SizedBox(height: 16),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
