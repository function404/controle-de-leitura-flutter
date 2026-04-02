import 'package:flutter/material.dart';
import '../models/modelos.dart';

class LoginScreen extends StatefulWidget {
  final Usuario? usuarioCadastrado;
  final bool modoNoturno;
  final VoidCallback aoAlternarTema;

  const LoginScreen({super.key, this.usuarioCadastrado, required this.modoNoturno, required this.aoAlternarTema});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _senhaCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.usuarioCadastrado != null) {
      _emailCtrl.text = widget.usuarioCadastrado!.email;
    }
  }

  void _entrar() async {
    if (_formKey.currentState!.validate()) {
      if (widget.usuarioCadastrado != null && _emailCtrl.text == widget.usuarioCadastrado!.email && _senhaCtrl.text == widget.usuarioCadastrado!.senha) {
        showDialog(context: context, barrierDismissible: false, builder: (context) => const Center(child: CircularProgressIndicator(color: Colors.deepOrange)));
        
        await Future.delayed(const Duration(seconds: 1));
        if (!mounted) return;
        Navigator.pop(context); 

        Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false, arguments: widget.usuarioCadastrado);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('E-mail ou senha inválidos.'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Acessar Estante'),
        centerTitle: true,
        actions: [
          IconButton(icon: Icon(widget.modoNoturno ? Icons.light_mode : Icons.dark_mode), onPressed: widget.aoAlternarTema),
        ],
      ),
      body: Center(child: 
        SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Icon(Icons.local_library_rounded, size: 90, color: Colors.deepOrange),
                const SizedBox(height: 24),
                const Text('Que bom ver você de volta!', textAlign: TextAlign.center, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 32),
                TextFormField(
                  controller: _emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(labelText: 'E-mail', border: OutlineInputBorder(), prefixIcon: Icon(Icons.alternate_email)),
                  validator: (v) => v!.isEmpty ? 'Campo obrigatório' : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _senhaCtrl,
                  obscureText: true,
                  decoration: const InputDecoration(labelText: 'Senha', border: OutlineInputBorder(), prefixIcon: Icon(Icons.password)),
                  validator: (v) => v!.isEmpty ? 'Campo obrigatório' : null,
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: widget.modoNoturno ? Colors.deepOrangeAccent : Colors.deepOrange,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: _entrar,
                  child: const Text('Acessar Minha Lista', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ),
                TextButton(
                  onPressed: () => Navigator.pushReplacementNamed(context, '/cadastro'),
                  child: const Text('Criar uma nova conta de leitor.'),
                )
              ],
            ),
          ),
        ),
      ) 
    );
  }
}