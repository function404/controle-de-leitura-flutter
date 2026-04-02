import 'package:flutter/material.dart';
import 'models/modelos.dart';
import 'screens/cadastro_screen.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const AppControleLeitura());
}

class AppControleLeitura extends StatefulWidget {
  const AppControleLeitura({super.key});

  @override
  State<AppControleLeitura> createState() => _AppControleLeituraState();
}

class _AppControleLeituraState extends State<AppControleLeitura> {
  bool _modoNoturno = false;

  void _alternarTema() {
    setState(() {
      _modoNoturno = !_modoNoturno;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Controle de Leitura',
      theme: _modoNoturno
          ? ThemeData.dark().copyWith(
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange, brightness: Brightness.dark),
              appBarTheme: AppBarTheme(backgroundColor: Colors.deepOrange, foregroundColor: Colors.white, elevation: 0),
            )
          : ThemeData.light().copyWith(
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
              appBarTheme: const AppBarTheme(backgroundColor: Colors.deepOrange, foregroundColor: Colors.white, elevation: 0),
            ),
      initialRoute: '/cadastro',
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/cadastro':
            return MaterialPageRoute(builder: (_) => CadastroScreen(modoNoturno: _modoNoturno, aoAlternarTema: _alternarTema));
          case '/login':
            final usuario = settings.arguments as Usuario?;
            return MaterialPageRoute(builder: (_) => LoginScreen(usuarioCadastrado: usuario, modoNoturno: _modoNoturno, aoAlternarTema: _alternarTema));
          case '/home':
            final usuario = settings.arguments as Usuario;
            return MaterialPageRoute(builder: (_) => HomeScreen(usuario: usuario, modoNoturno: _modoNoturno, aoAlternarTema: _alternarTema));
          default:
            return MaterialPageRoute(builder: (_) => const Scaffold(body: Center(child: Text('Rota não encontrada'))));
        }
      },
    );
  }
}