import 'package:app_de_matematica/BoasVindas.dart';
import 'package:flutter/material.dart';

// Páginas principais
import 'package:app_de_matematica/HomePage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'Conteudo.dart';
import 'Games.dart';
import 'DicasdeEstudo.dart';




void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final seenOnboarding = prefs.getBool('seenOnboarding') ?? false;

  runApp(MyApp(seenOnboarding: seenOnboarding));
}

class MyApp extends StatelessWidget {
  final bool seenOnboarding;
  const MyApp({super.key, required this.seenOnboarding});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Matemática Divertida',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        cardTheme: const CardTheme(
          clipBehavior: Clip.antiAlias,
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: seenOnboarding ? const MainPage() : const OnboardingPage(), // ajustado para tela init.
      // 👉 Agora inicia direto na MainPage
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;

  static final List<Widget> _widgetOptions = <Widget>[
    const HomePage(),
    const ContentPage(),
    const MathTipsPage(),
    const GamesPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  AppBar _buildAppBar() {
    String title;
    switch (_selectedIndex) {
      case 0:
        title = 'Matemática Divertida';
        break;
      case 1:
        title = 'Conteúdo';
        break;
      case 2:
        title = 'Dicas';
        break;
      case 3:
        title = 'Games';
        break;
      default:
        title = 'App';
    }

    return AppBar(
      backgroundColor: Colors.orange,
      title: Text(title),
      centerTitle: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Container(
        color: const Color(0xFFFEDA24), // fundo amarelo
        child: Center(
          child: _widgetOptions.elementAt(_selectedIndex),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.orange,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.black,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.book_outlined),
            label: 'Conteúdo',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.lightbulb_outline),
            label: 'Notificações',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.games_outlined),
            label: 'Games',
          ),
        ],
      ),
    );
  }
}

mixin ch {}
