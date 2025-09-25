import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class NotacaoCientifica extends StatelessWidget {
  const NotacaoCientifica ({super.key});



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
          title:  const Text('📘 Guia de Notações Científicas \n'),
          centerTitle: true,

          backgroundColor: Colors.deepOrangeAccent,
        ),
      body:  const SingleChildScrollView(


      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('🧩 O que é Notação Científica? \n', style: estiloTitulo),
            SizedBox( height: 8),
            
            Text('A notação científica é uma forma de escrever números muito grandes ou muito pequenos de maneira mais simples, usando potências de 10.'),
            SizedBox( height: 24),
            
            Text('👉 Em vez de escrever:\n'
            '0,00000000056'),
             SizedBox(height: 12),
             Text('podemos representar assim:\n'
             '5,6 × 10⁻¹⁰\n'

             'Ou, em vez de:\n'
              '98.000.000.000\n'
              'podemos escrever:'
              '9,8 × 10¹⁰ \n'),

              SizedBox(height: 17),

              Text('🔹 Estrutura da Notação Científica \n',
              style: estiloSubtitulo),
              Text('Um número em notação científica sempre tem a forma:\n'),

              SizedBox(height: 12),

              Text('a × 10ⁿ\n'
                  'Onde:\n'

                  'a → é um número real entre 1 e 10 (pode ser decimal).\n'

                  '10ⁿ → é uma potência de 10.\n'

                  'Se n > 0 → o número é grande (milhões, bilhões etc.).\n'

                 ' Se n < 0 → o número é pequeno (milésimos, milionésimos etc.).\n'
                  ),
              SizedBox(height: 11),
              Text('💡 Por que usamos notação científica? \n',
              style: estiloSubtitulo),

              Text('Facilita cálculos com números gigantes ou minúsculos.\n'

                  'Evita erros de zeros a mais.\n'

                  'É a forma usada na Ciência e Tecnologia (física, química, astronomia, engenharia)\n'

                 ' ✨ Exemplo:\n'
                 'A distância da Terra ao Sol é aproximadamente 149.600.000 km.\n'
                  'Em notação científica:'
                  '1,496 × 10⁸ km \n'
                 ),

              SizedBox(height: 11),

              Text('✅ Caso 2 – Número Pequeno?',
              style: estiloTitulo),
    
              Text('Exemplo: 0,0000092\n'

                'Coloque a vírgula depois do primeiro número diferente de zero:'
                '9,2'

                'Conte quantas casas a vírgula andou para a direita:\n'
                'Foram 6 casas.\n'

                'Coloque expoente negativo:\n'
                '9,2 × 10⁻⁶'
              ),

              SizedBox(height: 11),

              Text('🔹 Operações em Notação Científica \n',
              style: estiloTitulo),

              Text('➕ e ➖ (Soma e Subtração)\n'),
              SizedBox(height: 12),

              Text('Só podem ser feitas se o expoente for o mesmo.\n'
              'Exemplo:\n'
              '2,5 × 10³ + 3,1 × 10³ = 5,6 × 10³\n'
              ),
              SizedBox(height: 12),

              Text('✖️ Multiplicação', style: estiloSubtitulo),

              Text('Multiplica os números a e soma os expoentes.\n'
              'Exemplo:\n'
              '(3 × 10²) × (2 × 10⁴)\n'
              '= (3×2) × 10^(2+4)'
              '= 6 × 10⁶\n'),
              SizedBox(height: 12),

              Text('➗ Divisão', style: estiloSubtitulo,),
              Text('Divide os números a e subtrai os expoentes.\n'
              'Exemplo:\n'
              '(8 × 10⁵) ÷ (2 × 10²)\n'
              '= (8÷2) × 10^(5-2)\n'
              '= 4 × 10³\n'),
             SizedBox(height: 12),
             
             Text('🔹 Analogias para Entender Melhor\n', style: estiloTitulo),
             
             Text('Pense na notação científica como um atalho:\n'

                '* Em vez de escrever um texto enorme cheio de zeros, você usa um código mais compacto.\n'

                 '* É como salvar um contato no celular:\n'

                 'Você não precisa decorar todos os dígitos do número.\n'

                 'Basta salvar em “Maria” e o celular entende o resto.\n'

                 'Na ciência, “Maria” é o 10ⁿ, que guarda a quantidade de zeros.\n'
             ),
             SizedBox(height: 12),
              
             Text('🔹 Exercícios para Praticar\n', style: estiloSubtitulo),
            
            Text('Escreva em notação científica:\n'
            ),
            SizedBox(height: 14),

            Text(
                'a) 0,000072\n'


                'b) 54.000.000\n'

                'c) 0,0089\n'

            'Resolva:\n'

            'a) (5 × 10³) × (4 × 10²)\n'

            'b) (7,2 × 10⁶) ÷ (3 × 10²)\n'
            ),

            Text('🔹 Gabarito (para conferir depois de tentar)', style: estiloSubtitulo),

            Text(' 1. a) 7,2 × 10⁻⁵\n'
                '1.  b) 5,4 × 10⁷\n'
                '1.c) 8,9 × 10⁻³\n'

                '2. a) 2 × 10⁶\n'
                '2. b) 2,4 × 10⁴\n'












            )

            ]


    )

    )
      )
      );

  }
    );
   }
  }
