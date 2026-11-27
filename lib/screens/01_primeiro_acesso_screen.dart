import 'package:flutter/material.dart';

import '../app_state.dart';
import 'conta_local_screen.dart';

class WelcomeNewScreen extends StatelessWidget {
  const WelcomeNewScreen({super.key});

  static const _lilas = Color(0xFFF2E6F8);
  static const _roxo = Color(0xFF4D206F);
  static const _coral = Color(0xFFF6A6AD);

  void _abrirConta(BuildContext context, {required bool cadastro}) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ContaLocalScreen(cadastro: cadastro),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final temConta = AppState.instancia.temConta;
    return Scaffold(
      backgroundColor: _lilas,
      body: Stack(
        fit: StackFit.expand,
        children: [
          const Positioned(top: -29, left: -34, child: _Nuvem()),
          const Positioned(top: -38, right: -28, child: _Nuvem()),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, viewport) {
                final alturaMascote = (viewport.maxHeight * .29).clamp(
                  100.0,
                  228.0,
                );
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: viewport.maxHeight),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 420),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              const Text(
                                'NeuroSteps',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: _roxo,
                                  fontSize: 32,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 20),
                              Image.asset(
                                'assets/ilustracao_pe.png',
                                height: alturaMascote,
                                fit: BoxFit.contain,
                                excludeFromSemantics: true,
                              ),
                              const SizedBox(height: 20),
                              const Text(
                                'Uma descoberta a cada dia',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: _roxo,
                                  fontSize: 28,
                                  fontWeight: FontWeight.w800,
                                  height: 1.15,
                                ),
                              ),
                              const SizedBox(height: 10),
                              const Text(
                                'Observe e registre as descobertas da sua criança.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: _roxo,
                                  fontSize: 16,
                                  height: 1.4,
                                ),
                              ),
                              const SizedBox(height: 24),
                              FilledButton(
                                onPressed: () =>
                                    _abrirConta(context, cadastro: !temConta),
                                style: FilledButton.styleFrom(
                                  backgroundColor: _coral,
                                  foregroundColor: _roxo,
                                  minimumSize: const Size.fromHeight(52),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 20,
                                    vertical: 14,
                                  ),
                                  textStyle: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                child: Text(
                                  temConta ? 'Entrar' : 'Criar conta',
                                ),
                              ),
                              if (!temConta) ...[
                                const SizedBox(height: 10),
                                OutlinedButton(
                                  onPressed: () =>
                                      _abrirConta(context, cadastro: false),
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: _roxo,
                                    backgroundColor: const Color(0xFFFBF6FD),
                                    side: const BorderSide(color: _roxo),
                                    minimumSize: const Size.fromHeight(52),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 20,
                                      vertical: 14,
                                    ),
                                    textStyle: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  child: const Text('Entrar'),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _Nuvem extends StatelessWidget {
  const _Nuvem();

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/nuvens.png',
      width: 126,
      fit: BoxFit.contain,
      excludeFromSemantics: true,
    );
  }
}
