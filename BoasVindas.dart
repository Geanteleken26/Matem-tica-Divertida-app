import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'main.dart'; // Certifique-se de que está apontando para a página inicial correta

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({Key? key}) : super(key: key);

  // Função para salvar que o usuário já viu o onboarding
  Future<void> _setOnboardingSeen() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('seenOnboarding', true);
  }

  // Função chamada quando o usuário termina o onboarding
  void _onIntroEnd(BuildContext context) async {
    await _setOnboardingSeen();
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const MainPage()), // Substitua por sua main page
    );
  }

  @override
  Widget build(BuildContext context) {
    // Lista de cards
    final List<PageViewModel> pages = [
      PageViewModel(
        title: "Bem-vindo ao Matemática Divertida!",
        body: "Estude, Jogue, aprenda matemática da sua forma.",
        image: Center(
          child: Icon(Icons.abc_outlined, size: 120, color: Colors.green),
        ),
        decoration: const PageDecoration(
          titleTextStyle: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          bodyTextStyle: TextStyle(fontSize: 18),
          pageColor: Colors.amber,
          imagePadding: EdgeInsets.all(40),
        ),
      ),
      PageViewModel(
        title: "Organize Seus Estudos!",
        body: "Gerencie seus estudos com lembretes de uma forma simples.",
        image: Center(
          child: Icon(Icons.event_note, size: 120, color: Colors.blueAccent),
        ),
        decoration: const PageDecoration(
          titleTextStyle: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          bodyTextStyle: TextStyle(fontSize: 18),
          pageColor: Colors.amber,
          imagePadding: EdgeInsets.all(40),
        ),
      ),
      PageViewModel(
        title: " Prático e Seguro!",
        body: "Não coletamos dados pessoais, funciona offline e o melhor, livre de anúncios.  ",
        image: Center(
          child: Icon(Icons.rocket_launch, size: 120, color: Colors.green),
        ),
        decoration: const PageDecoration(
          titleTextStyle: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          bodyTextStyle: TextStyle(fontSize: 18),
          pageColor: Colors.amber,
          imagePadding: EdgeInsets.all(40),
        ),
      ),
    ];

    return IntroductionScreen(
      pages: pages,
      showSkipButton: false,
      showNextButton: true,
      next: const Icon(Icons.arrow_forward),
      done: const Text("Bora começar?", style: TextStyle(fontWeight: FontWeight.w600)),
      onDone: () => _onIntroEnd(context),
      dotsDecorator: const DotsDecorator(
        activeColor: Colors.blue,
        size: Size(10.0, 10.0),
        activeSize: Size(22.0, 10.0),
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(25.0)),
        ),
      ),
    );
  }
}
