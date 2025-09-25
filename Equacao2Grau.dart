import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Equacao2Grau extends StatelessWidget {
  const Equacao2Grau ({super.key});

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
      height: 1.5, // Melhora a legibilidade do texto
    );
    return OrientationBuilder(
      builder: (context, orientation) {
        return Scaffold(
          backgroundColor: Color(0xFFFEDA24),
          appBar: AppBar(
            title: const Text('Equação do 2° Grau'),
            centerTitle: true,
            backgroundColor: Colors.deepOrangeAccent,




          ),
          body: const SingleChildScrollView(
          child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          Text('🌟 Equações do 2º Grau \n'
              'A fórmula mágica dos “parênteses quadrados”!\n', style: estiloTitulo
          ),
          SizedBox(height: 8),

          Text('Oi, jovem desbravador(a) dos números! 👋\n'
             ' Você já se perguntou por que em alguns jogos você ganha duas chances de vitória? \n'
              'Pois é, na matemática acontece algo parecido:\n' 
              'quando a gente fala de equação do 2º grau, muitas vezes encontramos duas respostas\n'
              'possíveis para o mesmo problema.\n'
          ),
          SizedBox(height: 13),  
            
          Text('🔎 Mas afinal, o que é uma equação do 2º grau?', style: estiloTitulo
          ),
          Text('É toda equação que pode ser escrita no formato:\n'

              'ax2+bx+c=0\n'),
          SizedBox(height: 12),

          Text('a,b,c são números reais (sendo que a ≠ 0, senão vira equação do 1º grau).\n'
             ' O “x²”\n'
              ' 👉 Outra forma de chamar é quadrática. Não porque ela tem quatro lados 😅, mas porque vem da palavra quadrado.\n'
          ),
            
          Text('🎯 Exemplo do dia a dia:', style: estiloSubtitulo
          ),
          
          Text('Imagine que você está jogando basquete 🏀.\n'
              'A bola faz aquele arco bonito até chegar na cesta.\n'
              'O caminho da bola é descrito por uma função do 2º grau. \n'
              'Se a cesta estiver na altura certa, podemos calcular quando e onde a bola passa ali. 😮\n'
          ),
          SizedBox(height: 12),

          Text('Outro exemplo: sabe aquele joguinho de corrida 🚗💨 onde o carro sobe e desce rampas?\n'
              'O formato da rampa pode ser modelado por uma parábola, que nada mais é que o “desenho” da equação do 2º grau no gráfico.\n'
          ),
          SizedBox(height: 12),

          Text('🧮 Como resolver?', style: estiloTitulo
          ),

          Text('Aqui entra o superpoder dos matemáticos: a fórmula de Bhaskara (que na real se chama Fórmula Quadrática, mas vamos dar o crédito ao “tio Bhaskara” 😅):'
              ' x = (-b ± √(b² - 4ac)) / (2a)\n'
              'Essa raiz quadrada aí dentro chama-se ∆ (delta):\n'
              'Δ=b2−4ac\n'
          ),
          SizedBox(height: 12),

          Text('🚦 O papel do Delta:', style: estiloSubtitulo),

          Text('Se ∆ > 0 → duas soluções diferentes (duas respostas para o x).\n'

               'Se ∆ = 0 → uma solução única (a bola bateu no aro e caiu certinho).\n'

               'Se ∆ < 0 → nenhuma solução real (a bola passou longe da cesta 😂).\n'
          ),
          SizedBox(height: 12),
            
          Text('⚡ Exemplo prático:', style: estiloTitulo),
          
          Text('Problema: “Um foguete de festinha junina 🎆 é lançado e sua altura em metros, depois de\n'

              't segundos, é dada por:\n'
              'h(t)=−5t2+20t\n'
              'Quando o foguete volta ao chão?\n'
          ),






  
            


            ]
          )
          ),
        ),



        );

      },
    );
  }






}