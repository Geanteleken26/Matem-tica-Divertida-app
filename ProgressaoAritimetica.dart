import 'package:flutter/material.dart';
import 'package:flutter/material.dart';

class Progressaoaritimetica extends StatelessWidget {
  const Progressaoaritimetica({super.key});

  @override
  Widget build(BuildContext context) {
    // TextStyles para padronizar a aparência dos textos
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
      color: Colors.black87,
    );

    return OrientationBuilder(builder: (context, orientation) {

       return Scaffold(
           backgroundColor: Color(0xFFFEDA24),
        appBar: AppBar(
          title: const Text('📘 Guia da PA'),
          centerTitle: true,
          backgroundColor: Colors.deepOrangeAccent,
        ),
        body: SafeArea(
            child: SingleChildScrollView(

                child: Padding(

                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                      const Text('🧩 O que é Progressão Aritmética?', style: estiloTitulo),
                  const SizedBox(height: 8),
                  const Text(
                    'Progressão Aritmética (PA) é uma sequência de números em que cada termo, a partir do segundo, é obtido somando (ou subtraindo) sempre o mesmo valor — a razão (r).',
                    style: estiloCorpo,
                  ),
                  const SizedBox(height: 20),

                  const Text('📌 Fórmula geral da PA', style: estiloSubtitulo),
                  const SizedBox(height: 8),
                  const Text(
                    'aₙ = a₁ + (n - 1) ⋅ r\n'

                    'onde:\n'
                  '• a₁ → primeiro termo\n'
                  '• n → posição do termo\n'
                  '• r → razão da PA\n'
                  '• aₙ → termo na posição n\n',
                  style: estiloCorpo,
                  ),
                  const SizedBox(height: 20),

                  const Text('🔍 Exemplo básico (PA crescente)', style: estiloSubtitulo),
                  const SizedBox(height: 8),
                  const Text(
                    'Imagine que você resolveu economizar:'

                    'No 1º dia: R\$ 5'
                  'No 2º dia: R\$ 8'
                  'No 3º dia: R\$ 11\n'

                  'Percebeu? Aumenta sempre R\$ 3 — essa é a razão r = 3. Sequência: 5, 8, 11, 14, 17, ...\n',
                    style: estiloCorpo,
                  ),
                  const SizedBox(height: 16),

                  const Text('💡 No 10º dia, você terá R\$ 32 guardados. (Parabéns! Só não gaste tudo com pizza 😅)',
                      style: estiloCorpo),
                  const SizedBox(height: 18),

                  const Text('🔄 PA crescente x PA decrescente', style: estiloSubtitulo),
                  const SizedBox(height: 8),
                  const Text(
                    '• PA crescente: r > 0 → os termos aumentam.'
                    '• PA decrescente: r < 0 → os termos diminuem.',
                    style: estiloCorpo,
                  ),
                  const SizedBox(height: 12),
                  const Text('🎯 Exemplo decrescente: 20, 15, 10, 5, 0... (razão: r = -5)', style: estiloCorpo),
                  const SizedBox(height: 20),

                  const Text('🧮 Soma dos termos de uma PA', style: estiloSubtitulo),
                  const SizedBox(height: 8),
                  const Text(
                      'Às vezes queremos somar os primeiros n termos. Use a fórmula:\n'

                      'Sₙ = (a₁ + aₙ) ⋅ n / 2'
                          'Onde aₙ pode ser encontrada com a fórmula geral da PA.\n',
                style: estiloCorpo,
                ),
                const SizedBox(height: 12),

                const Text('💡 Exemplo: Somar os 10 primeiros termos da PA 5, 8, 11, ... (r = 3)', style: estiloSubtitulo),
                const SizedBox(height: 8),
                const Text(
                    '• Primeiro termo: a₁ = 5 \n'
                    '• Razão: r = 3 \n'
                    '• 10º termo: a₁₀ = a₁ + (10 - 1)⋅r = 5 + 9⋅3 = 5 + 27 = 32\n'

            'Agora a soma: \n'
            'S₁₀ = (a₁ + a₁₀) ⋅ 10 / 2 = (5 + 32) ⋅ 10 / 2 = 37 ⋅ 5 = 185\n'
                    '✅ Você teria R\$ 185 guardados ao final dos 10 dias.\n',
        style: estiloCorpo,
      ),
      const SizedBox(height: 20),

      const Text('💡 Analogia divertida', style: estiloSubtitulo),
      const SizedBox(height: 8),
      const Text(
      'Pense numa PA como uma escada:\n'
      '* a₁ é o primeiro degrau.\n'
      '• Cada passo que você sobe (ou desce) é a razão r.\n'
      '• n é quantos degraus você subiu.\n'
      '• aₙ é em qual degrau você está.\n'
      '• Sₙ é quantos degraus você já percorreu no total.\n'

      'Se r for negativo, é como descer a escada — cuidado pra não tropeçar! 😆',
      style: estiloCorpo,
      ),
      const SizedBox(height: 20),

      const Text('📌 Desafio rápido para você',
      style: estiloSubtitulo),
      const SizedBox(height: 8),
      const Text(
      '1) Uma PA começa com 2 e tem razão 4. Qual é o 15º termo?\n'
      '2) Uma PA começa com 100 e tem razão -7. Qual é o 8º termo?\n'
      '3) Some os 20 primeiros termos da PA: 1, 4, 7, ...\n'

      '(Respostas no final para você conferir!)',
      style: estiloCorpo,
      ),
      const SizedBox(height: 20),

      const Divider(),
      const SizedBox(height: 12),

      const Text('👉 Continuação: mais exemplos, dicas e truques', style: estiloTitulo),
      const SizedBox(height: 12),

      const Text('🔎 Como encontrar a razão (r) quando você conhece dois termos', style: estiloSubtitulo),
      const SizedBox(height: 8),
      const Text(
      'Se você sabe a_k e a_m (k ≠ m), então:\n'

      'r = (a_m - a_k) / (m - k)\n'

      'Exemplo: se a₂ = 7 e a₅ = 16, então r = (16 - 7) / (5 - 2) = 9 / 3 = 3.\n',
       style: estiloCorpo,
      ),
      const SizedBox(height: 16),

      const Text('🎯 Encontrar n quando você conhece um termo (aₙ)', style: estiloSubtitulo),
      const SizedBox(height: 8),
      const Text(
      'Se você tem aₙ e quer descobrir n:\n'

      'n = ((aₙ - a₁) / r) + 1\n'

      'Lembre-se de verificar se (aₙ - a₁) é múltiplo de r quando r for inteiro — caso contrário, n não será um número inteiro.\n',
      style: estiloCorpo,
      ),
      const SizedBox(height: 16),

      const Text('💡 Dicas rápidas (memorização)', style: estiloSubtitulo),
      const SizedBox(height: 8),
      const Text(
      '• Para achar aₙ: pense "partir do primeiro termo e dar (n-1) passos de tamanho r\n'
      '• A soma Sₙ é como "média do primeiro e último termo" vezes o número de termos: Sₙ = média ⋅ n.\n'
      '• Se r é 0, todos os termos são iguais (PA constante).\n',
      style: estiloCorpo,
      ),
      const SizedBox(height: 16),

      const Text('⚠️ Erros comuns', style: estiloSubtitulo),
      const SizedBox(height: 8),
      const Text(
      '• Esquecer o (n - 1) na fórmula de aₙ.\n'
      '• Misturar a₁ com a₀ (normalmente usamos a₁ como primeiro termo).\n'
      '• Usar a fórmula da PA geométrica (PG) por engano.\n'
      '• Calcular Sₙ sem primeiro encontrar corretamente aₙ quando necessário.\n',
      style: estiloCorpo,
      ),
      const SizedBox(height: 20),

      const Text('🧠 Mini-exercícios extras (pratique):', style: estiloSubtitulo),
      const SizedBox(height: 8),
      const Text(
      '1) Encontre a razão de uma PA que passa por 12 (3º termo) e 20 (7º termo).\n'
      '2) Em uma PA, a₁ = 8 e S₅ = 65. Encontre r.\n'
      '3) Determine o menor n tal que aₙ ≥ 100 numa PA com a₁ = 10 e r = 6.\n',
      style: estiloCorpo,
      ),
      const SizedBox(height: 20),

      const Divider(),
      const SizedBox(height: 12),

      const Text('🎯 Respostas dos desafios (confira e entenda):\n',
      style: estiloSubtitulo),
      const SizedBox(height: 8),
      const Text(
      'Desafio anterior:\n'
      '1) a₁₅ = 2 + (15 - 1)⋅4 = 2 + 14⋅4 = 2 + 56 = 58\n'
      '2) a₈ = 100 + (8 - 1)⋅(-7) = 100 + 7⋅(-7) = 100 - 49 = 51\n'
      '3) Para a PA 1, 4, 7, ... temos a₁ = 1, r = 3 → a₂₀ = 1 + 19⋅3 = 58\n'
      'S₂₀ = (a₁ + a₂₀) ⋅ 20 / 2 = (1 + 58) ⋅ 20 / 2 = 59 ⋅ 10 = 590\n'

      '(Repare que a soma S₂₀ correta é 590 — sempre confira os passos!)\n',
      style: estiloCorpo,
      ),
      const SizedBox(height: 24),


      ],
      ),
      ),
      ),
      ),
      );

    });
  }
}
