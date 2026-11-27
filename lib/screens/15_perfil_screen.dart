import '../app_state.dart';

import 'package:flutter/material.dart';

import '05_inicio_screen.dart';
import '06_jornada_screen.dart';
import '12_descobertas_screen.dart';
import '10_registrar_descoberta_screen.dart';
import '16_editar_dados_responsavel_screen.dart';
import '17_editar_perfil_crianca_screen.dart';
import '18_privacidade_seguranca_screen.dart';
import '01_primeiro_acesso_screen.dart';

class PerfilScreen extends StatefulWidget {
  final String nomeResponsavel;
  final String nomeCrianca;
  final String relacaoResponsavel;

  const PerfilScreen({
    super.key,
    required this.nomeResponsavel,
    this.nomeCrianca = 'Maria',
    this.relacaoResponsavel = 'Mãe',
  });

  @override
  State<PerfilScreen> createState() => _PerfilScreenState();
}

class _PerfilScreenState extends State<PerfilScreen> {
  int _currentIndex = 3;

  late String _nomeResponsavel;
  late String _nomeCrianca;
  late String _relacaoResponsavel;

  @override
  void initState() {
    super.initState();
    _nomeResponsavel = widget.nomeResponsavel;
    _nomeCrianca = widget.nomeCrianca;
    _relacaoResponsavel = widget.relacaoResponsavel;
  }

  void _abrirRegistrarDescoberta() {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            RegistrarDescobertaScreen(
              nomeResponsavel: _nomeResponsavel,
              nomeCrianca: _nomeCrianca,
              relacaoResponsavel: _relacaoResponsavel,
              tituloMissao: 'Nova Descoberta',
              etapaDescricao: 'Registro livre',
            ),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(0.0, 1.0);
          const end = Offset.zero;
          const curve = Curves.easeInOutCubic;
          var tween = Tween(
            begin: begin,
            end: end,
          ).chain(CurveTween(curve: curve));
          var offsetAnimation = animation.drive(tween);
          return SlideTransition(position: offsetAnimation, child: child);
        },
        transitionDuration: const Duration(milliseconds: 350),
        reverseTransitionDuration: const Duration(milliseconds: 300),
      ),
    );
  }

  Future<void> _abrirEditarDadosResponsavel() async {
    final resultado = await Navigator.push<Map<String, String>>(
      context,
      MaterialPageRoute(
        builder: (context) => EditarDadosResponsavelScreen(
          nomeResponsavel: _nomeResponsavel,
          nomeCrianca: _nomeCrianca,
          relacaoResponsavel: _relacaoResponsavel,
        ),
      ),
    );
    if (resultado != null && mounted) await _salvarPerfil(resultado);
  }

  Future<void> _abrirEditarPerfilCrianca() async {
    final resultado = await Navigator.push<Map<String, String>>(
      context,
      MaterialPageRoute(
        builder: (context) => EditarPerfilCriancaScreen(
          nomeCrianca: _nomeCrianca,
          dataNascimento: AppState.instancia.perfil?['dataNascimento'] ?? '',
          observacoes: AppState.instancia.perfil?['observacoesPerfil'] ?? '',
        ),
      ),
    );
    if (resultado != null && mounted) await _salvarPerfil(resultado);
  }

  Future<void> _salvarPerfil(Map<String, String> alteracoes) async {
    final perfil = {
      ...?AppState.instancia.perfil,
      'nomeResponsavel': _nomeResponsavel,
      'nomeCrianca': _nomeCrianca,
      'relacaoResponsavel': _relacaoResponsavel,
    };
    for (final campo in [
      'nomeResponsavel',
      'nomeCrianca',
      'relacaoResponsavel',
    ]) {
      final valor = alteracoes[campo]?.trim();
      if (valor != null && valor.isNotEmpty) perfil[campo] = valor;
    }
    for (final campo in ['dataNascimento', 'observacoesPerfil']) {
      if (alteracoes.containsKey(campo)) perfil[campo] = alteracoes[campo]!;
    }
    try {
      await AppState.instancia.salvarPerfil(perfil);
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Não foi possível atualizar o perfil.')),
        );
      }
      return;
    }
    if (!mounted) return;
    setState(() {
      _nomeResponsavel = perfil['nomeResponsavel']!;
      _nomeCrianca = perfil['nomeCrianca']!;
      _relacaoResponsavel = perfil['relacaoResponsavel']!;
    });
  }

  bool _saindo = false;

  Future<void> _sair() async {
    setState(() => _saindo = true);
    try {
      await AppState.instancia.sair();
    } catch (_) {
      if (mounted) {
        setState(() => _saindo = false);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Não foi possível sair do perfil.')),
        );
      }
      return;
    }
    if (!mounted) return;
    final navegador = Navigator.of(context);
    navegador.pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => const WelcomeNewScreen()),
      (_) => false,
    );
  }

  void _abrirPrivacidadeSeguranca() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const PrivacidadeSegurancaScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2E6F8),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(32),
                    topRight: Radius.circular(32),
                  ),
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Meu perfil',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF8635D0),
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Gerencie suas informações e as preferências do aplicativo.',
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFF7A7A7A),
                          height: 1.3,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: Colors.grey.shade200,
                            width: 1,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.02),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 56,
                              height: 56,
                              decoration: BoxDecoration(
                                color: const Color(0xFFE0F7FA),
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: const Color(0xFF00ACC1)
                                      .withOpacity(0.3),
                                  width: 1,
                                ),
                              ),
                              child: const Center(
                                child: Icon(
                                  Icons.person_outline,
                                  color: Color(0xFF00ACC1),
                                  size: 30,
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        _nomeResponsavel,
                                        style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFF8635D0),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFE0F7FA),
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),
                                        child: const Text(
                                          'Responsável',
                                          style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.bold,
                                            color: Color(0xFF00ACC1),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '$_relacaoResponsavel de $_nomeCrianca',
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: Color(0xFF7A7A7A),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'INFORMAÇÕES',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF7A7A7A),
                          letterSpacing: 0.8,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _buildConfigItem(
                        icon: Icons.person_outline,
                        iconColor: const Color(0xFF00ACC1),
                        iconBgColor: const Color(0xFFE0F7FA),
                        titulo: 'Dados do responsável',
                        subtitulo:
                            'Edite seu nome e sua relação com a criança.',
                        onTap: _abrirEditarDadosResponsavel,
                      ),
                      const SizedBox(height: 12),
                      _buildConfigItem(
                        icon: Icons.sentiment_satisfied_outlined,
                        iconColor: const Color(0xFFFF8A65),
                        iconBgColor: const Color(0xFFFFEBEE),
                        titulo: 'Perfil da criança',
                        subtitulo:
                            'Consulte e edite as informações de $_nomeCrianca.',
                        onTap: _abrirEditarPerfilCrianca,
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'PREFERÊNCIAS',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF7A7A7A),
                          letterSpacing: 0.8,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _buildConfigItem(
                        icon: Icons.shield_outlined,
                        iconColor: const Color(0xFF00ACC1),
                        iconBgColor: const Color(0xFFE0F7FA),
                        titulo: 'Privacidade e segurança',
                        subtitulo: 'Configure o bloqueio de acesso e consulte os cuidados com seus dados.',
                        onTap: _abrirPrivacidadeSeguranca,
                      ),
                      const SizedBox(height: 12),
                      OutlinedButton.icon(
                        onPressed: _saindo ? null : _sair,
                        icon: const Icon(Icons.logout),
                        label: const Text('Sair do perfil'),
                      ),
                      const SizedBox(height: 28),
                      Row(
                        children: [
                          Icon(
                            Icons.lock_outline,
                            size: 16,
                            color: Colors.grey.shade500,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Suas informações e descobertas ficam neste dispositivo.',
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        color: Colors.transparent,
        padding: const EdgeInsets.only(left: 16, right: 16, bottom: 20),
        child: SizedBox(
          height: 68,
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFFF2E6F8),
              borderRadius: BorderRadius.circular(34),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 15,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _buildNavItem(
                  asset: 'assets/icone_inicio.png',
                  label: 'Início',
                  isSelected: _currentIndex == 0,
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => InicioScreen(
                          nomeResponsavel: _nomeResponsavel,
                          nomeCrianca: _nomeCrianca,
                          relacaoResponsavel: _relacaoResponsavel,
                        ),
                      ),
                    );
                  },
                ),
                _buildNavItem(
                  asset: 'assets/pegada_jornada.png',
                  label: 'Jornada',
                  isSelected: _currentIndex == 1,
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => JornadaScreen(
                          nomeResponsavel: _nomeResponsavel,
                          nomeCrianca: _nomeCrianca,
                          relacaoResponsavel: _relacaoResponsavel,
                        ),
                      ),
                    );
                  },
                ),
                GestureDetector(
                  onTap: _abrirRegistrarDescoberta,
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFFE818B).withOpacity(0.4),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Image.asset(
                      'assets/botao_adicionar.png',
                      width: 48,
                      height: 48,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 48,
                          height: 48,
                          decoration: const BoxDecoration(
                            color: Color(0xFFFE818B),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.add,
                            color: Colors.white,
                            size: 24,
                          ),
                        );
                      },
                    ),
                  ),
                ),
                _buildNavItem(
                  asset: 'assets/icone_busca.png',
                  label: 'Descobertas',
                  isSelected: _currentIndex == 2,
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DescobertasScreen(
                          nomeResponsavel: _nomeResponsavel,
                          nomeCrianca: _nomeCrianca,
                          relacaoResponsavel: _relacaoResponsavel,
                        ),
                      ),
                    );
                  },
                ),
                _buildNavItem(
                  asset: 'assets/icone_perfil.png',
                  label: 'Perfil',
                  isSelected: _currentIndex == 3,
                  onTap: () => setState(() => _currentIndex = 3),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildConfigItem({
    required IconData icon,
    required Color iconColor,
    required Color iconBgColor,
    required String titulo,
    required String subtitulo,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey.shade200, width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.02),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: iconBgColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: iconColor, size: 24),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    titulo,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF8635D0),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitulo,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF7A7A7A),
                      height: 1.25,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Color(0xFFFE818B), size: 22),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required String asset,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    final color = isSelected
        ? const Color(0xFF8635D0)
        : const Color(0xFF8A8A8A);
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6.0, vertical: 4.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _IconePng(asset: asset, color: color, size: 22),
              const SizedBox(height: 2),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: isSelected
                        ? FontWeight.bold
                        : FontWeight.normal,
                    color: color,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _IconePng extends StatelessWidget {
  final String asset;
  final Color color;
  final double size;

  const _IconePng({required this.asset, required this.color, this.size = 24});

  @override
  Widget build(BuildContext context) {
    return ColorFiltered(
      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
      child: Image.asset(
        asset,
        width: size,
        height: size,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return Icon(Icons.circle_outlined, color: color, size: size);
        },
      ),
    );
  }
}
