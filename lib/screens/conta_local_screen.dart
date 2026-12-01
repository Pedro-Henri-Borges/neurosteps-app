import 'package:flutter/material.dart';

import '../app_state.dart';
import '../conta_local.dart';
import '../protecao_local.dart';
import '02_dados_responsavel_screen.dart';
import '05_inicio_screen.dart';

class ContaLocalScreen extends StatefulWidget {
  const ContaLocalScreen({super.key, required this.cadastro});

  final bool cadastro;

  @override
  State<ContaLocalScreen> createState() => _ContaLocalScreenState();
}

class _ContaLocalScreenState extends State<ContaLocalScreen> {
  final _formulario = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _senha = TextEditingController();
  bool _ocupado = false;
  bool _ocultarSenha = true;
  String? _erro;

  @override
  void dispose() {
    _email.dispose();
    _senha.dispose();
    super.dispose();
  }

  Future<void> _enviar() async {
    if (_ocupado || !_formulario.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    setState(() {
      _ocupado = true;
      _erro = null;
    });
    final estado = AppState.instancia;
    try {
      final perfil = estado.perfil;
      if (widget.cadastro) {
        if (perfil?['protecao'] == 'true' && !await confirmarIdentidade()) {
          return;
        }
        final conta = await ContaLocal.criar(_email.text, _senha.text);
        if (!mounted) return;
        if (perfil == null) {
          _senha.clear();
          await Navigator.of(context).push<void>(
            MaterialPageRoute(
              builder: (_) => DadosResponsavelScreen(conta: conta),
            ),
          );
          return;
        }
        await estado.cadastrarConta(conta, perfil);
      } else if (!await estado.entrar(_email.text, _senha.text)) {
        if (mounted) setState(() => _erro = 'E-mail ou senha incorretos.');
        return;
      }
      if (!mounted) return;
      final perfilAtual = estado.perfil!;
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute<void>(
          builder: (_) => InicioScreen(
            nomeResponsavel: perfilAtual['nomeResponsavel']!,
            nomeCrianca: perfilAtual['nomeCrianca']!,
            relacaoResponsavel: perfilAtual['relacaoResponsavel']!,
          ),
        ),
        (_) => false,
      );
    } catch (_) {
      if (mounted) {
        setState(() => _erro = 'Não foi possível concluir o acesso ao perfil.');
      }
    } finally {
      if (mounted) setState(() => _ocupado = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final titulo = widget.cadastro ? 'Criar conta' : 'Entrar';
    if (!widget.cadastro && !AppState.instancia.temConta) {
      return Scaffold(
        appBar: AppBar(title: const Text('Entrar')),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              const Text(
                'Crie uma conta para acessar o NeuroSteps neste aparelho.',
              ),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: () => Navigator.of(context).pushReplacement(
                  MaterialPageRoute<void>(
                    builder: (_) => const ContaLocalScreen(cadastro: true),
                  ),
                ),
                child: const Text('Criar conta'),
              ),
            ],
          ),
        ),
      );
    }
    return Scaffold(
      appBar: AppBar(title: Text(titulo)),
      body: SafeArea(
        child: Form(
          key: _formulario,
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              if (widget.cadastro) ...[
                Text(
                  AppState.instancia.perfil == null
                      ? 'Sua conta e suas descobertas ficam neste aparelho.'
                      : 'Crie uma senha para acessar seu perfil e as descobertas já salvas.',
                ),
                const SizedBox(height: 20),
              ],
              TextFormField(
                controller: _email,
                enabled: !_ocupado,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                autocorrect: false,
                maxLength: 254,
                decoration: const InputDecoration(
                  labelText: 'E-mail',
                  counterText: '',
                ),
                validator: (value) {
                  final email = ContaLocal.normalizarEmail(value ?? '');
                  return RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(email)
                      ? null
                      : 'Digite um e-mail válido.';
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _senha,
                enabled: !_ocupado,
                obscureText: _ocultarSenha,
                autocorrect: false,
                enableSuggestions: false,
                maxLength: 128,
                decoration: InputDecoration(
                  labelText: 'Senha',
                  counterText: '',
                  helperText: widget.cadastro
                      ? 'Use pelo menos 8 caracteres.'
                      : null,
                  suffixIcon: IconButton(
                    tooltip: _ocultarSenha ? 'Mostrar senha' : 'Ocultar senha',
                    icon: Icon(
                      _ocultarSenha
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                    ),
                    onPressed: () =>
                        setState(() => _ocultarSenha = !_ocultarSenha),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty)
                    return 'Digite a senha.';
                  if (widget.cadastro && value.length < 8)
                    return 'Use pelo menos 8 caracteres.';
                  return null;
                },
                onFieldSubmitted: (_) => _enviar(),
              ),
              if (_erro != null)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(
                    _erro!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: _ocupado ? null : _enviar,
                child: Text(_ocupado ? 'Aguarde…' : titulo),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
