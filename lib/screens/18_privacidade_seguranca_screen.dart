import 'package:flutter/material.dart';

import '../app_state.dart';
import '../protecao_local.dart';

class PrivacidadeSegurancaScreen extends StatefulWidget {
  const PrivacidadeSegurancaScreen({super.key});

  @override
  State<PrivacidadeSegurancaScreen> createState() =>
      _PrivacidadeSegurancaScreenState();
}

class _PrivacidadeSegurancaScreenState
    extends State<PrivacidadeSegurancaScreen> {
  bool _ocupado = false;

  void _mensagem(String texto) =>
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(texto)));

  Future<void> _alterarProtecao(bool ativar) async {
    setState(() => _ocupado = true);
    try {
      if (!await confirmarIdentidade()) return;
      final estado = AppState.instancia;
      await estado.salvarPerfil({
        ...estado.perfil!,
        'protecao': ativar.toString(),
      });
      if (mounted) setState(() {});
    } catch (_) {
      if (mounted) {
        _mensagem('Confira se este aparelho tem bloqueio de tela configurado.');
      }
    } finally {
      if (mounted) setState(() => _ocupado = false);
    }
  }

  Future<void> _apagarDescobertas() async {
    final confirmou = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Apagar descobertas?'),
        content: const Text(
          'Os registros e anexos deste aparelho serão apagados permanentemente.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Apagar'),
          ),
        ],
      ),
    );
    if (!mounted || confirmou != true) return;
    setState(() => _ocupado = true);
    try {
      await AppState.instancia.limparTudo();
      if (mounted) _mensagem('Descobertas apagadas.');
    } catch (_) {
      if (mounted) _mensagem('Não foi possível apagar todos os registros.');
    } finally {
      if (mounted) setState(() => _ocupado = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final protegida = AppState.instancia.perfil?['protecao'] == 'true';
    return Scaffold(
      appBar: AppBar(title: const Text('Privacidade e segurança')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SwitchListTile(
            title: const Text('Bloqueio do aparelho'),
            subtitle: const Text(
              'Ao reabrir o app com uma sessão ativa, use o PIN, a senha ou a biometria do aparelho.',
            ),
            value: protegida,
            onChanged: _ocupado ? null : _alterarProtecao,
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.delete_outline),
            title: const Text('Apagar descobertas e anexos'),
            onTap: _ocupado ? null : _apagarDescobertas,
          ),
        ],
      ),
    );
  }
}
