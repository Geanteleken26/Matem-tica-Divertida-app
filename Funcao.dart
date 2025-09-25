import 'package:flutter/material.dart';

const TextStyle kEstiloTitulo = TextStyle(
  fontSize: 22,
  fontWeight: FontWeight.bold,
  color: Colors.blueAccent,
);

const TextStyle kEstiloSubtitulo = TextStyle(
  fontSize: 18,
  fontWeight: FontWeight.bold,
  color: Colors.black87,
);

const TextStyle kEstiloCorpo = TextStyle(
  fontSize: 16,
  height: 1.5,
);

class Funcao extends StatelessWidget {
  const Funcao({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFEDA24),
      appBar: AppBar(
        title: const Text('📘 Guia da Função'),
        centerTitle: true,
        backgroundColor: Colors.deepOrangeAccent,
      ),
      body: OrientationBuilder(
        builder: (context, orientation) {
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('E aí, galera! Beleza? 👋', style: kEstiloTitulo),
                  const SizedBox(height: 12),
                  Text(
                    'Bora desvendar um dos mistérios mais "arrepiantes" da matemática? 😱 Estou falando da Função! 🤯\n\n'
                        'Pode relaxar, não é nenhum bicho de sete cabeças. Pensa comigo: a função é como uma máquina de transformação. ⚙️ '
                        'Você coloca algo de um lado e sai outra coisa do outro. Simples, né? 😉',
                    style: kEstiloCorpo,
                  ),
                  const SizedBox(height: 12),
                  Text('O que é uma Função? 🧐', style: kEstiloSubtitulo),
                  const SizedBox(height: 8),
                  Text(
                    'Imagina que a função é um chef de cozinha muito criativo. 👨‍🍳 Ele pega um ingrediente (o domínio) e transforma em um prato delicioso (a imagem). 😋 '
                        'Mas ele tem uma regra de ouro: cada ingrediente só pode ser transformado em um único prato. ☝️',
                    style: kEstiloCorpo,
                  ),
                  const SizedBox(height: 8),


                  Text(
                    'Por exemplo, se ele pegar um ovo 🥚, só vai sair um bolo 🎂. Não pode sair um bolo e uma omelete ao mesmo tempo. Sacou a lógica? 🤔 '
                        'Essa regra é superimportante! Se essa regra não for seguida, não é uma função. 🚫',
                    style: kEstiloCorpo,
                  ),
                  const SizedBox(height: 12),
                  Text('Função no dia a dia? Onde isso se aplica? 🤷‍♂️', style: kEstiloSubtitulo),
                  const SizedBox(height: 8),
                  Text(
                    'Você acha que função só serve para prova? 📚 Nada disso! A matemática está em tudo, inclusive nas coisas mais legais. 😎',
                    style: kEstiloCorpo,
                  ),

                  const SizedBox(height: 8),
                  Text(
                    'Exemplo 1: O "match" no jogo! ⚽️🎮\n'
                        'Pensa em um jogo de futebol (tipo FIFA ou eFootball). A função aqui é o "botão de chute". 🎯 '
                        'Quando você aperta esse botão (o domínio), a bola vai em direção ao gol (a imagem). 🥅 '
                        'E a regra de ouro? O chute é único! Você não aperta o botão e a bola vai para o gol e para a lateral ao mesmo tempo, certo? 😉',
                    style: kEstiloCorpo,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Exemplo 2: A plantação de tomate! 🍅👩‍🌾\n'
                        'Sabe, a função também é útil lá no campo! Pensa na colheita de tomates. 🚜 A quantidade de sementes que você planta (o domínio) influencia na quantidade de tomates que você colhe (a imagem). '
                        'Claro, vários fatores podem alterar o resultado, mas a ideia é a mesma. Quanto mais sementes, mais tomates. 🌱➡️🍅',
                    style: kEstiloCorpo,
                  ),
                  const SizedBox(height: 12),
                  Text('Resolvendo um exercício juntos! 💪', style: kEstiloSubtitulo),
                  const SizedBox(height: 8),
                  Text(
                    'Problema:\nUm fazendeiro vende ovos caipiras a R\$ 2,50 a dúzia. 🥚 A função que representa o valor a ser pago, de acordo com o número de dúzias compradas, é f(x)=2,50x, onde x é o número de dúzias.\n\n'
                        'Se um cliente compra 8 dúzias, quanto ele vai pagar? 💰',
                    style: kEstiloCorpo,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Passo a passo:\n'
                        'Entenda o que a função faz: A função f(x)=2,50x mostra que o valor (f(x)) é o resultado da multiplicação do preço da dúzia (R\$ 2,50) pelo número de dúzias compradas (x).\n\n'
                        'Substitua o valor de x: O problema diz que o cliente comprou 8 dúzias. Então, vamos trocar o x por 8 na nossa função.\n'
                        'f(8)=2,50⋅8\n\n'
                        'Faça a conta: Agora é só multiplicar! ✖️\n'
                        'f(8)=20\n\n'
                        'Responda a pergunta: O cliente vai pagar R\$ 20,00. ✅',
                    style: kEstiloCorpo,
                  ),
                  const SizedBox(height: 12),
                  Text('Agora é a sua vez! 🚀', style: kEstiloSubtitulo),
                  const SizedBox(height: 8),
                  Text(
                    'Problema:\nA sua operadora de celular 📱 oferece um plano de internet com uma taxa fixa de R\$ 30,00 por mês, mais R\$ 2,00 por gigabyte (GB) de dados que você usa.\n\n'
                        'A função que representa o gasto mensal é g(x)=30+2x, onde x é a quantidade de gigabytes de internet consumida.\n\n'
                        'Se você usou 10 GB de dados, qual será o valor total da sua conta? 🤑',
                    style: kEstiloCorpo,
                  ),
                  const SizedBox(height: 12),
                  Text('Dicas extras:', style: kEstiloSubtitulo),
                  const SizedBox(height: 8),
                  Text('• Sempre identifique o domínio (o que você varia) e a imagem (o que depende dessa variação).', style: kEstiloCorpo),
                  const SizedBox(height: 6),
                  Text('• Se a função é do tipo linear (f(x)=ax+b), lembre-se que “a” é o coeficiente angular (inclinação) e “b” é o deslocamento vertical (intercepto).', style: kEstiloCorpo),
                  const SizedBox(height: 6),
                  Text('• Teste pontos simples (x=0, x=1) para entender rapidamente o comportamento da função.', style: kEstiloCorpo),
                  const SizedBox(height: 12),
                  Text('Desafios (respostas ao final):', style: kEstiloSubtitulo),
                  const SizedBox(height: 8),
                  Text('1) Um feirante cobra R\$ 5,00 por maço de ervas. Escreva a função h(x) que representa quanto ele recebe por x maços e calcule h(7).', style: kEstiloCorpo),
                  const SizedBox(height: 8),
                  Text('2) A tarifa de um táxi tem uma bandeirada fixa de R\$ 4,50 mais R\$ 1,80 por quilômetro rodado. Escreva a função t(d) e calcule o valor para 12 km.', style: kEstiloCorpo),
                  const SizedBox(height: 8),
                  Text('3) (Bônus) Uma loja oferece 10% de desconto sobre o preço P. Escreva a função desconto(P) e calcule o preço final se P = R\$ 150,00.', style: kEstiloCorpo),
                  const SizedBox(height: 12),
                  const Divider(),
                  const SizedBox(height: 8),
                  Text('Respostas:', style: kEstiloSubtitulo),
                  const SizedBox(height: 8),
                  Text('Exemplo resolvido (ovos): f(8)=2,50×8 = R\$ 20,00.', style: kEstiloCorpo),
                  const SizedBox(height: 8),
                  Text('Seu desafio (operadora): g(x)=30+2x → g(10)=30+2×10 = 30+20 = R\$ 50,00.', style: kEstiloCorpo),
                  const SizedBox(height: 8),
                  Text('Desafios:', style: kEstiloSubtitulo),
                  const SizedBox(height: 8),
                  Text('1) h(x)=5x → h(7)=5×7 = R\$ 35,00.', style: kEstiloCorpo),
                  const SizedBox(height: 8),
                  Text('2) t(d)=4,50+1,80d → t(12)=4,50+1,80×12 = 4,50+21,60 = R\$ 26,10.', style: kEstiloCorpo),
                  const SizedBox(height: 8),
                  Text('3) desconto(P)=P−0,10P = 0,90P → para P=150: 0,90×150 = R\$ 135,00.', style: kEstiloCorpo),
                  const SizedBox(height: 16),
                  Text(
                    'Bônus final: Pratique sempre com exemplos reais (mercado, contas do celular, receita de bolo). '
                        'Se quiser, eu transformo estes exercícios em um quiz interativo para o seu app Flutter! 🚀',
                    style: kEstiloCorpo,
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
