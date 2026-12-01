import 'package:flutter/material.dart';

import 'app_state.dart';
import 'screens/01_primeiro_acesso_screen.dart';
import 'screens/05_inicio_screen.dart';
import 'screens/19_desbloqueio_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MyApp(inicializacao: AppState.instancia.carregar()));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key, required this.inicializacao});

  final Future<void> inicializacao;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _desbloqueado = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'NeuroSteps',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF2E6F8),
        useMaterial3: true,
      ),
      home: FutureBuilder<void>(
        future: widget.inicializacao,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Scaffold(
              body: Center(
                child: Text('Não foi possível abrir os dados locais.'),
              ),
            );
          }
          if (snapshot.connectionState != ConnectionState.done) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }
          final estado = AppState.instancia;
          final perfil = estado.perfil;
          if (perfil == null || !estado.temConta || estado.sessaoEncerrada) {
            return const WelcomeNewScreen();
          }
          if (perfil['protecao'] == 'true' && !_desbloqueado) {
            return DesbloqueioScreen(
              onDesbloqueado: () => setState(() => _desbloqueado = true),
            );
          }
          return InicioScreen(
            nomeResponsavel: perfil['nomeResponsavel']!,
            nomeCrianca: perfil['nomeCrianca']!,
            relacaoResponsavel: perfil['relacaoResponsavel']!,
          );
        },
      ),
    );
  }
}
