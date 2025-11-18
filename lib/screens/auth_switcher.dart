import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'signup_screen.dart';

// Enum para gerenciar o estado atual da tela de autenticação
enum AuthPage { login, signup }

class AuthSwitcher extends StatefulWidget {
  const AuthSwitcher({super.key});

  @override
  State<AuthSwitcher> createState() => _AuthSwitcherState();
}


class _AuthSwitcherState extends State<AuthSwitcher> {
  AuthPage _currentPage = AuthPage.login;

  // Função para alternar para a tela de Cadastro
  void _showSignup() {
    setState(() {
      _currentPage = AuthPage.signup;
    });
  }

  // Função para alternar para a tela de Login
  void _showLogin() {
    setState(() {
      _currentPage = AuthPage.login;
    });
  }

  @override
  Widget build(BuildContext context){
    if (_currentPage == AuthPage.login){
      // Passa a função para ir ao Cadastro
      return LoginScreen(onSignup: _showSignup);
    } else {
      // Passa a função para voltar ao Login
      return SignupScreen(onSignIn: _showLogin);
    }
  }
}