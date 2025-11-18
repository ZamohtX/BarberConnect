// lib/screens/signup_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Importa o AuthService que criamos
import '../services/auth_service.dart';

class SignupScreen extends ConsumerWidget {
  // Recebe a função para voltar para a tela de Login
  final VoidCallback onSignIn;

  const SignupScreen({required this.onSignIn, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Criar Nova Conta')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Tela de Cadastro - (Aguardando Campos e Lógica)', style: TextStyle(fontSize: 18)),
              const SizedBox(height: 100),

              // Botão placeholder
              ElevatedButton(
                onPressed: () {
                  // TODO: Chamará a função _submitSignup
                },
                child: const Text('Cadastrar'),
              ),

              const SizedBox(height: 20),

              // Botão para voltar para o Login
              TextButton(
                onPressed: onSignIn,
                child: const Text('Já tem conta? Fazer Login.'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}