// lib/screens/login_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Importa o AuthService que criamos
import '../services/auth_service.dart';

class LoginScreen extends ConsumerStatefulWidget {
  // Recebe a função para ir para a tela de Cadastro
  final VoidCallback onSignup; 

  const LoginScreen({required this.onSignup, super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  // TODO: Controladores de texto, Chave do formulário e estado de loading serão implementados aqui.

  // TODO: Função _submitLogin para chamar o AuthService será implementada aqui.

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Entrar no Barber Connect')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Tela de Login - (Aguardando Campos e Lógica)', style: TextStyle(fontSize: 18)),
              const SizedBox(height: 100),

              // Botão placeholder
              ElevatedButton(
                onPressed: () {
                  // TODO: Chamará a função _submitLogin
                },
                child: const Text('Entrar'),
              ),
              
              const SizedBox(height: 20),

              // Botão para ir para o Cadastro
              TextButton(
                onPressed: widget.onSignup, 
                child: const Text('Não tem conta? Cadastre-se aqui.'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}