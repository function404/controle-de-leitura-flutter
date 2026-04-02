import 'package:flutter/material.dart';
import '../models/modelos.dart';

class CadastroScreen extends StatefulWidget {
  final bool modoNoturno;
  final VoidCallback aoAlternarTema;

  const CadastroScreen({super.key, required this.modoNoturno, required this.aoAlternarTema});

  @override
  State<CadastroScreen> createState() => _CadastroScreenState();
}

class _CadastroScreenState extends State<CadastroScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nomeCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _senhaCtrl = TextEditingController();

  void _cadastrar() {
    if (_formKey.currentState!.validate()) {
      final novoUsuario = Usuario(nome: _nomeCtrl.text, email: _emailCtrl.text, senha: _senhaCtrl.text);
      Navigator.pushReplacementNamed(context, '/login', arguments: novoUsuario);
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Cadastro concluído com sucesso!'),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nova Conta'),
        centerTitle: true,
        actions: [
          IconButton(icon: Icon(widget.modoNoturno ? Icons.light_mode : Icons.dark_mode), onPressed: widget.aoAlternarTema),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Icon(Icons.auto_stories_rounded, size: 90, color: Colors.deepOrange),
                const SizedBox(height: 24),
                const Text('Crie seu perfil de leitor', textAlign: TextAlign.center, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 32),
                TextFormField(
                  controller: _nomeCtrl,
                  decoration: const InputDecoration(labelText: 'Nome Completo', border: OutlineInputBorder(), prefixIcon: Icon(Icons.person)),
                  validator: (v) => v!.isEmpty ? 'Informe seu nome' : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(labelText: 'E-mail', border: OutlineInputBorder(), prefixIcon: Icon(Icons.alternate_email)),
                  validator: (v) => !v!.contains('@') ? 'Informe um e-mail válido' : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _senhaCtrl,
                  obscureText: true,
                  decoration: const InputDecoration(labelText: 'Senha', border: OutlineInputBorder(), prefixIcon: Icon(Icons.password)),
                  validator: (v) => v!.length < 6 ? 'A senha deve ter no mínimo 6 caracteres' : null,
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: widget.modoNoturno ? Colors.deepOrangeAccent : Colors.deepOrange,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: _cadastrar,
                  child: const Text('Cadastrar e Avançar', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ),
                TextButton(
                  onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
                  child: const Text('Já possuo uma conta. Fazer Login.'),
                )
              ],
            ),
          ),
        ),
      )  
    );
  }
}