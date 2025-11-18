import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


//  - Provedor da Instancida do FirebaseAuth
final firebaseAuthProvider = Provider<FirebaseAuth>((ref){
  // Retorna a instância padrão do Firebase Auth
  return FirebaseAuth.instance;
});

//  - Provedor do Estado de Autenticação (StramProvider)
// Este provdor 'escuta' as mudanças no estado de login em tempo real
// e notifica a UI se o usuario está logado (User) ou deslogado (null)
final authStateChangesProvider = StreamProvider<User?>((ref){
  return ref.watch(firebaseAuthProvider).authStateChanges();
});

//  - Classe de Serviço de Autenticação (Logica de Negocio)
// Encapsula as chamadas de API do Firebase (Login, Cadastro, Logout).

class AuthService {
  final Ref ref;
  
  AuthService(this.ref);

  FirebaseAuth get _auth => ref.read(firebaseAuthProvider);
  
  // Tenta logar o usuario com e-mail e senha
  Future<void> signInWithEmailPassword({
    required String email,
    required String password,
  }) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw e.message ?? 'Erro desconhecido ao tentar fazer login.';
    }
  }

  // Cria um novo usuário com e-mail e senha
  Future<void> signUpWithEmailPassword({
    required String email,
    required String password,
  }) async {
    try {
      await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password
        );
        // Nota: Futuramente, adicionaremos aqui o passo de salvarv o perfil do fireStore
    } on FirebaseAuthException catch (e){
      throw e.message ?? 'Erro desconhecido ao tentar fazer o cadastro.';
    }
  }

  // Desloga o usuário atual.
  Future<void> signOut() async{
    await _auth.signOut();
  }
}

  // Provedor de Serviço (Para ser injetado nas telas/widgets)
  final authServiceProvider = Provider<AuthService>((ref){
    return AuthService(ref);
  });


