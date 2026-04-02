import 'package:flutter/material.dart';
import '../models/modelos.dart';

class HomeScreen extends StatelessWidget {
  final Usuario usuario;
  final bool modoNoturno;
  final VoidCallback aoAlternarTema;

  HomeScreen({
    super.key, 
    required this.usuario,
    required this.modoNoturno,
    required this.aoAlternarTema,
  });

  final List<Livro> _livrosLidos = [
    Livro(titulo: 'React Native em Ação', autor: 'Nader Dabit'),
    Livro(titulo: 'Como Treinar Seu Dragão', autor: 'Cressida Cowell'),
    Livro(titulo: 'Naruto - Vol. 1', autor: 'Masashi Kishimoto'),
    Livro(titulo: 'Jujutsu Kaisen - Vol. 0', autor: 'Gege Akutami'),
    Livro(titulo: 'Diario de banana', autor: 'Jeff Kinney'),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Minha Estante', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: Icon(modoNoturno ? Icons.light_mode : Icons.dark_mode),
            onPressed: aoAlternarTema,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isDark 
                      ? [Colors.deepOrange, Colors.black87] 
                      : [Colors.deepOrangeAccent, Colors.deepOrange[100]!],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.15),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white.withValues(alpha: 0.2),
                    child: const Icon(Icons.person, size: 35, color: Colors.white),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'E aí, ${usuario.nome}!',
                          style: const TextStyle(
                            fontSize: 24, 
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Pronto para a próxima leitura?',
                          style: TextStyle(fontSize: 15, color: Colors.white.withValues(alpha: 0.9)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            const Text(
              'Últimas Leituras',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.separated(
                itemCount: _livrosLidos.length,
                separatorBuilder: (context, index) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final livro = _livrosLidos[index];
                  return ListTile(
                    contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                    leading: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: isDark ? Colors.deepOrangeAccent.withValues(alpha: 0.1) : Colors.deepOrange[50],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.book, 
                        color: isDark ? Colors.deepOrangeAccent : Colors.deepOrange
                      ),
                    ),
                    title: Text(livro.titulo, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    subtitle: Text(livro.autor, style: const TextStyle(height: 1.4)),
                    trailing: const Icon(Icons.bookmark_added, color: Colors.grey),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}