import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'firebase_options.dart';



//    Inicialização
void main() async {
  // Garente que o binding nativo esteja pronto.
  WidgetsFlutterBinding.ensureInitialized();

  // Inicialização do Firebase usando as opções geradas.
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Rodar o App com o ProviderScope (para Riverpod)
  runApp(
    const ProviderScope(
      child: BarberConnectApp(),
    ),
  );
}



//    Widget Raiz
class BarberConnectApp extends StatelessWidget {
  const BarberConnectApp({super.key});

  @override
  Widget build(BuildContext context){
    return MaterialApp(
      title: 'Barber Connect',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const Scaffold(
        body: Center(
          child: Text(
            'Fase 1 Concluida! \n Infraestrutura firebase OK',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),          ),
        ),
      ),
    );
  }
}   