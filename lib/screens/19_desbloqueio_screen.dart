import 'package:flutter/material.dart';

import '../protecao_local.dart';

class DesbloqueioScreen extends StatefulWidget {
  const DesbloqueioScreen({super.key, required this.onDesbloqueado});

  final VoidCallback onDesbloqueado;

  @override
  State<DesbloqueioScreen> createState() => _DesbloqueioScreenState();
}

class _DesbloqueioScreenState extends State<DesbloqueioScreen> {
  bool _ocupado = false;
  String? _erro;

  Future<void> _desbloquear() async {
    setState(() {
      _ocupado = true;
      _erro = null;
    });
    try {
      if (await confirmarIdentidade() && mounted) widget.onDesbloqueado();
    } catch (_) {
      if (mounted) {
        setState(() => _erro = 'Não foi possível acessar o perfil local.');
      }
    } finally {
      if (mounted) setState(() => _ocupado = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.lock_outline, size: 48),
              const SizedBox(height: 16),
              Text(
                'NeuroSteps',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              if (_erro != null)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Text(_ocupado ? 'Aguarde…' : 'Desbloquear'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
