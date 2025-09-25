import 'package:flutter/material.dart';

// A classe que representa cada dica de matemática.
// Usar uma classe deixa o código mais organizado e fácil de ler.
class MathTip {
  final String title;
  final String description;
  final IconData icon;
  final Color color;

  const MathTip({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });
}

// A página que exibirá as dicas. Agora ela é um componente independente.
class MathTipsPage extends StatelessWidget {
  const MathTipsPage({super.key});

  // Aqui criamos nossa lista de dicas. É fácil adicionar, remover ou editar dicas aqui.
  final List<MathTip> _mathTips = const [
    MathTip(
      title: 'Não decore, entenda a fofoca!',
      description:
      'Fórmula não é feitiço do Harry Potter. Tente entender a lógica por trás dela. A matemática é uma grande história de fofoca entre números, descubra o enredo!',
      icon: Icons.lightbulb_outline,
      color: Colors.amber,
    ),

    MathTip(
      title: 'Construa sua armadura, Homem de Ferro',
      description:
      'O Tony Stark não nasceu com superpoderes, ele construiu sua armadura com estudo e prática. Cada fórmula que você aprende, cada exercício que você faz, é uma nova peça na sua armadura para a prova.',
      icon: Icons.construction,
      color: Colors.red,
    ),

    MathTip(
      title: 'Amigo(a) do Pitágoras',
      description:
      'O Teorema de Pitágoras não vai pedir pizza pra você, mas ele aparece em mais lugares que parente em dia de festa. Dê uma atenção especial pra ele!',
      icon: Icons.square_foot_outlined,
      color: Colors.lightBlue,
    ),

    MathTip(
      title: 'O Círculo do Doutor Estranho',
      description:
      'Trigonometria e o círculo trigonométrico parecem magia, né? Pense nele como um portal do Doutor Estranho: cada ângulo (grau ou radiano) te leva pra um valor exato de seno e cosseno. Domine o círculo!',
      icon: Icons.circle_outlined,
      color: Colors.orangeAccent,
    ),

    MathTip(
      title: 'Transforme em um game',
      description:
      'Resolva exercícios como se fossem fases de um jogo. Cada lista de exercícios é um "chefão". Derrote-o para ganhar XP (e nota boa, claro).',
      icon: Icons.sports_esports_outlined,
      color: Colors.redAccent,
    ),

    MathTip(
      title: 'Tenha a paciência do Hulk',
      description:
      'Lembra do Bruce Banner? Ele precisa de controle pra não virar o Hulk na hora errada. Em problemas longos, tenha paciência e controle. Respire fundo e resolva passo a passo, sem "esmagar" as etapas.',
      icon: Icons.psychology_alt,
      color: Colors.green,
    ),

    MathTip(
      title: 'Ensine o que aprendeu',
      description:
      'A melhor forma de saber se você realmente entendeu algo é tentar explicar para outra pessoa (ou para o seu bicho de estimação). Se eles entenderem, você está no caminho certo!',
      icon: Icons.group_outlined,
      color: Colors.green,
    ),

    MathTip(
      title: 'Seja digno, como o Thor',
      description:
      'O Mjolnir só vai pra quem é digno. A nota boa também! Para ser digno, você precisa praticar. Faça os exercícios, tire as dúvidas. A cada lista resolvida, você se torna mais digno do 10.',
      icon: Icons.auto_fix_high, // Ícone de martelo/ferramenta mágica
      color: Colors.blueGrey,
    ),

    MathTip(
      title: 'Não seja um "cosseno"',
      description:
      'Ficar "co-ssenso" (com sono) na aula não vai ajudar. Se a aula estiver chata, tente resolver os problemas antes do professor. Vira uma competição!',
      icon: Icons.self_improvement_outlined,
      color: Colors.orange,
    ),

    MathTip(
      title: 'Junte as Joias do Infinito',
      description:
      'Pense em cada matéria da matemática (álgebra, geometria, etc.) como uma Joia do Infinito. Sozinhas são poderosas, mas quando você junta todas pra resolver um problema complexo... SNAP! Você se torna inevitável.',
      icon: Icons.diamond_outlined,
      color: Colors.yellow,
    ),

    MathTip(
      title: 'Errar é o tempero',
      description:
      'Cada erro é uma pista do que você precisa focar. Não tenha medo de errar a conta. O importante é entender por que errou e não cometer o mesmo erro na prova!',
      icon: Icons.bug_report_outlined,
      color: Colors.teal,
    ),

    MathTip(
      title: 'Entenda as Variáveis (do Multiverso)',
      description:
      'No multiverso, existem várias versões de um herói. Na matemática, "x" e "y" são variáveis que podem assumir vários valores. Sua missão é descobrir qual a versão exata da variável que resolve aquele problema específico!',
      icon: Icons.looks_one_outlined,
      color: Colors.lightBlue,
    ),

    MathTip(
      title: 'Use a tecnologia a seu favor',
      description:
      'Existem apps e sites incríveis (como Photomath e Khan Academy) que podem te ajudar a visualizar os problemas. Use o celular pra algo além de ver memes!',
      icon: Icons.phone_android_outlined,
      color: Colors.purpleAccent,
    ),

    MathTip(
      title: 'A Velocidade do Flash',
      description:
      'Ser rápido como o Flash é ótimo, mas até ele precisa ter precisão pra não atravessar a parede errada. Resolva os exercícios com agilidade, mas sempre volte e confira os cálculos. A precisão evita o desastre!',
      icon: Icons.flash_on_outlined,
      color: Colors.red,
    ),


    MathTip(
      title: 'A Chave Mestra de Bhaskara',
      description:
      'A fórmula de Bhaskara parece assustadora, mas pense nela como uma chave mestra que abre todas as portas das equações de segundo grau. Entenda o que é delta (Δ) e o resto fica fácil. Você terá o poder nas mãos!',
      icon: Icons.key_outlined,
      color: Colors.brown,
    ),

    MathTip(
      title: 'Pense como o Batman',
      description:
      'O Batman não tem superpoderes, ele tem preparo e um cinto de utilidades. Seu caderno de fórmulas é o seu cinto! Organize-o, saiba qual "ferramenta" (fórmula) usar para cada tipo de vilão (problema) e esteja sempre preparado.',
      icon: Icons.business_center_outlined, // Ícone de maleta/cinto
      color: const Color(0xFF4F4F4F), // Um cinza escuro, cor do Batman
    ),

    MathTip(
      title: 'Construindo com Euclides',
      description:
      'A geometria de Euclides é a base de tudo. Pense nos postulados e teoremas como as fundações de um prédio. Se a base for forte e você entender as regras, poderá construir qualquer argumento lógico sem que ele desmorone.',
      icon: Icons.foundation_outlined,
      color: Colors.indigo,
    ),

    MathTip(
      title: 'Visão de Gavião Arqueiro',
      description:
      'O Gavião Arqueiro nunca erra o alvo porque tem foco total. Ao ler um problema, tenha foco de Gavião: identifique os dados importantes, o que a questão realmente pede e qual a melhor "flecha" (fórmula) para acertar o alvo.',
      icon: Icons.filter_center_focus,
      color: Colors.deepPurple,
    ),






  ];

  @override
  Widget build(BuildContext context) {
    // Scaffold é a estrutura básica da página.
    return Scaffold(
      // Adiciona um degradê legal no fundo.
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        // Adiciona um degradê na AppBar também.
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.deepPurple, Colors.purpleAccent],
              begin: Alignment.topLeft,

            ),
          ),
        ),
        // O botão de voltar que você pediu!

        title: const Text(
          'Detonando na Matemática',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        elevation: 10,
        shadowColor: Colors.deepPurple.withOpacity(0.5),
      ),
      // O corpo da nossa página será responsivo.
      body: OrientationBuilder(
        builder: (context, orientation) {
          // Se a tela estiver na vertical, usamos uma ListView.
          if (orientation == Orientation.portrait) {
            return _buildPortraitLayout();
          } else {
            // Se estiver na horizontal, usamos uma GridView.
            return _buildLandscapeLayout();
          }
        },
      ),
    );
  }

  // Método que constrói o layout para o modo Retrato (vertical).
  Widget _buildPortraitLayout() {
    return ListView.builder(
      // Adiciona um espaçamento em volta da lista.
      padding: const EdgeInsets.all(12.0),
      // O número de itens na nossa lista de dicas.
      itemCount: _mathTips.length,
      // Constrói cada item da lista.
      itemBuilder: (context, index) {
        final tip = _mathTips[index];
        return _buildTipCard(tip);
      },
    );
  }

  // Método que constrói o layout para o modo Paisagem (horizontal).
  Widget _buildLandscapeLayout() {
    return GridView.builder(
      padding: const EdgeInsets.all(16.0),
      // Define como a grade será construída.
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // Duas colunas.
        crossAxisSpacing: 16.0, // Espaçamento horizontal entre os cards.
        mainAxisSpacing: 16.0, // Espaçamento vertical entre os cards.
        childAspectRatio: 1.5, // Proporção dos cards (largura / altura).
      ),
      itemCount: _mathTips.length,
      itemBuilder: (context, index) {
        final tip = _mathTips[index];
        return _buildTipCard(tip);
      },
    );
  }

  // O Widget que desenha o card de cada dica.
  // Reutilizamos este mesmo widget tanto na lista quanto na grade!
  Widget _buildTipCard(MathTip tip) {
    return Card(
      elevation: 5.0,
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.0),
      ),
      child: Container(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Linha com o ícone e o título.
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: tip.color,
                  child: Icon(tip.icon, size: 22.0, color: Colors.white),
                ),
                const SizedBox(width: 12.0),
                Expanded(
                  child: Text(
                    tip.title,
                    style: TextStyle(
                      fontSize: 18.0,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[800],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12.0),
            // A descrição da dica.
            Text(
              tip.description,
              style: TextStyle(
                fontSize: 15.0,
                color: Colors.grey[600],
                height: 1.3, // Altura da linha para melhor legibilidade.
              ),
            ),
          ],
        ),
      ),
    );
  }
}


