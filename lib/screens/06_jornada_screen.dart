import 'package:flutter/material.dart';
import '../app_state.dart';
import '05_inicio_screen.dart';
import '12_descobertas_screen.dart';
import '15_perfil_screen.dart';
import '10_registrar_descoberta_screen.dart';

class JornadaScreen extends StatefulWidget {
  final String nomeResponsavel;
  final String nomeCrianca;
  final String relacaoResponsavel;

  const JornadaScreen({
    super.key,
    required this.nomeResponsavel,
    this.nomeCrianca = 'Maria',
    this.relacaoResponsavel = 'Mãe',
  });

  @override
  State<JornadaScreen> createState() => _JornadaScreenState();
}

class _JornadaScreenState extends State<JornadaScreen> {
  int _currentIndex = 1;

  List<Map<String, dynamic>> get _etapas => [
        {
          'numero': '7',
          'titulo': 'Conquistas',
          'descricao': 'Reúna pequenas descobertas e momentos que deseja celebrar.',
          'cor': const Color(0xFF26A69A),
          'progresso': 0.0,
        },
        {
          'numero': '6',
          'titulo': 'Interação',
          'descricao': 'Explore como ela participa de brincadeiras e se relaciona com outras pessoas.',
          'cor': const Color(0xFFE57373),
          'progresso': 0.0,
        },
        {
          'numero': '5',
          'titulo': 'Regulação',
          'descricao': 'Observe situações e recursos que ajudam a encontrar conforto.',
          'cor': const Color(0xFFFF8A65),
          'progresso': 0.0,
        },
        {
          'numero': '4',
          'titulo': 'Rotina',
          'descricao': 'Conheça hábitos, transições e momentos do dia.',
          'cor': const Color(0xFF81C784),
          'progresso': 0.0,
        },
        {
          'numero': '3',
          'titulo': 'Sensibilidade',
          'descricao': 'Perceba como sons, luzes, texturas e outros estímulos são vivenciados.',
          'cor': const Color(0xFFFFB300),
          'progresso': 0.0,
        },
        {
          'numero': '2',
          'titulo': 'Comunicação',
          'descricao': 'Observe como ela expressa sentimentos e necessidades.',
          'cor': const Color(0xFF00ACC1),
          'progresso': 0.0,
        },
        {
          'numero': '1',
          'titulo': 'Conhecendo a Criança',
          'descricao': 'Observe interesses, escolhas e preferências do cotidiano.',
          'cor': const Color(0xFFFE818B),
          'progresso': AppState.instancia.progressoEtapa1,
        },
      ];

  void _abrirRegistrarDescoberta() {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => RegistrarDescobertaScreen(
          nomeResponsavel: widget.nomeResponsavel,
          nomeCrianca: widget.nomeCrianca,
          relacaoResponsavel: widget.relacaoResponsavel,
          tituloMissao: 'Jornada de Descoberta',
        ),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(0.0, 1.0);
          const end = Offset.zero;
          const curve = Curves.easeInOutCubic;
          var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
          var offsetAnimation = animation.drive(tween);
          return SlideTransition(position: offsetAnimation, child: child);
        },
        transitionDuration: const Duration(milliseconds: 350),
        reverseTransitionDuration: const Duration(milliseconds: 300),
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
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Jornada de Descoberta',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF8635D0),
                    ),
                  ),
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color(0xFFFFE0B2),
                      border: Border.all(color: Colors.white, width: 2),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: const Center(
                      child: Icon(Icons.person, color: Color(0xFF8635D0), size: 28),
                    ),
                  ),
                ],
              ),
            ),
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
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: Opacity(
                        opacity: 0.9,
                        child: Image.asset(
                          'assets/linha_jornada.png',
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(color: Colors.white);
                          },
                        ),
                      ),
                    ),
                    SingleChildScrollView(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFE818B),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.2),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(Icons.explore_outlined, color: Colors.white, size: 24),
                                ),
                                const SizedBox(width: 14),
                                const Expanded(
                                  child: Text(
                                    'Você pode começar por qualquer etapa e voltar quando quiser.',
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                      height: 1.3,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 24),
                          AnimatedBuilder(
                            animation: AppState.instancia,
                            builder: (context, _) {
                              final etapas = _etapas;
                              return Column(
                                children: etapas.map((etapa) {
                                  final int index = etapas.indexOf(etapa);
                                  final bool isEven = index % 2 == 0;
                                  final String numero = etapa['numero'] as String;
                                  final String titulo = etapa['titulo'] as String;
                                  final String descricao = etapa['descricao'] as String;
                                  final Color cor = etapa['cor'] as Color;
                                  final double progresso = etapa['progresso'] as double;

                                  final circleWidget = Container(
                                    width: 52,
                                    height: 52,
                                    decoration: BoxDecoration(
                                      color: cor,
                                      shape: BoxShape.circle,
                                      boxShadow: [
                                        BoxShadow(
                                          color: cor.withOpacity(0.3),
                                          blurRadius: 8,
                                          offset: const Offset(0, 3),
                                        ),
                                      ],
                                    ),
                                    child: Center(
                                      child: Text(
                                        numero,
                                        style: const TextStyle(
                                          fontSize: 22,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  );

                                  final textCardWidget = Expanded(
                                    child: Container(
                                      padding: const EdgeInsets.all(14),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(16),
                                        border: Border.all(color: Colors.grey.shade200, width: 1),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(0.02),
                                            blurRadius: 6,
                                            offset: const Offset(0, 2),
                                          ),
                                        ],
                                      ),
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
                                          const SizedBox(height: 3),
                                          Text(
                                            descricao,
                                            style: const TextStyle(
                                              fontSize: 11,
                                              color: Color(0xFF7A7A7A),
                                              height: 1.25,
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(4),
                                            child: LinearProgressIndicator(
                                              value: progresso,
                                              backgroundColor: Colors.grey.shade200,
                                              valueColor: AlwaysStoppedAnimation<Color>(cor),
                                              minHeight: 4,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );

                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 20.0),
                                    child: Row(
                                      children: isEven
                                          ? [circleWidget, const SizedBox(width: 16), textCardWidget]
                                          : [textCardWidget, const SizedBox(width: 16), circleWidget],
                                    ),
                                  );
                                }).toList(),
                              );
                            },
                          ),
                          const SizedBox(height: 30),
                        ],
                      ),
                    ),
                  ],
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
                          nomeResponsavel: widget.nomeResponsavel,
                          nomeCrianca: widget.nomeCrianca,
                          relacaoResponsavel: widget.relacaoResponsavel,
                        ),
                      ),
                    );
                  },
                ),
                _buildNavItem(
                  asset: 'assets/pegada_jornada.png',
                  label: 'Jornada',
                  isSelected: _currentIndex == 1,
                  onTap: () => setState(() => _currentIndex = 1),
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
                          child: const Icon(Icons.add, color: Colors.white, size: 24),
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
                          nomeResponsavel: widget.nomeResponsavel,
                          nomeCrianca: widget.nomeCrianca,
                          relacaoResponsavel: widget.relacaoResponsavel,
                        ),
                      ),
                    );
                  },
                ),
                _buildNavItem(
                  asset: 'assets/icone_perfil.png',
                  label: 'Perfil',
                  isSelected: _currentIndex == 3,
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PerfilScreen(
                          nomeResponsavel: widget.nomeResponsavel,
                          nomeCrianca: widget.nomeCrianca,
                          relacaoResponsavel: widget.relacaoResponsavel,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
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
    final color = isSelected ? const Color(0xFF8635D0) : const Color(0xFF8A8A8A);
    return GestureDetector(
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
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IconePng extends StatelessWidget {
  final String asset;
  final Color color;
  final double size;

  const _IconePng({
    required this.asset,
    required this.color,
    this.size = 24,
  });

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