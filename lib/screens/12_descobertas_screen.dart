import 'package:flutter/material.dart';

import '../app_state.dart';
import '05_inicio_screen.dart';
import '06_jornada_screen.dart';
import '15_perfil_screen.dart';
import '10_registrar_descoberta_screen.dart';
import '13_categoria_detalhe_screen.dart';

class DescobertasScreen extends StatefulWidget {
  final String nomeResponsavel;
  final String nomeCrianca;
  final String relacaoResponsavel;

  const DescobertasScreen({
    super.key,
    required this.nomeResponsavel,
    this.nomeCrianca = 'Maria',
    this.relacaoResponsavel = 'Mãe',
  });

  @override
  State<DescobertasScreen> createState() => _DescobertasScreenState();
}

class _DescobertasScreenState extends State<DescobertasScreen> {
  int _currentIndex = 2;

  void _abrirRegistrarDescoberta() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RegistrarDescobertaScreen(
          nomeResponsavel: widget.nomeResponsavel,
          nomeCrianca: widget.nomeCrianca,
          relacaoResponsavel: widget.relacaoResponsavel,
          tituloMissao: 'Nova Descoberta',
          etapaDescricao: 'Registro livre',
        ),
      ),
    );
  }

  void _abrirDetalheCategoria(String categoria) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CategoriaDetalheScreen(
          nomeResponsavel: widget.nomeResponsavel,
          nomeCrianca: widget.nomeCrianca,
          relacaoResponsavel: widget.relacaoResponsavel,
          categoria: categoria,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final categoriasDef = [
      {
        'titulo': 'Interesses',
        'cor': const Color(0xFFE0F7FA),
        'corTexto': const Color(0xFF00ACC1),
        'icone': Icons.emoji_objects_outlined,
      },
      {
        'titulo': 'Comunicação',
        'cor': const Color(0xFFFFEBEE),
        'corTexto': const Color(0xFFE57373),
        'icone': Icons.chat_bubble_outline,
      },
      {
        'titulo': 'Sensibilidades',
        'cor': const Color(0xFFFFEBEE),
        'corTexto': const Color(0xFFE57373),
        'icone': Icons.favorite_border,
      },
      {
        'titulo': 'Rotina',
        'cor': const Color(0xFFFFF9C4),
        'corTexto': const Color(0xFFFFB300),
        'icone': Icons.schedule_outlined,
      },
      {
        'titulo': 'Regulação',
        'cor': const Color(0xFFEDE7F6),
        'corTexto': const Color(0xFF8635D0),
        'icone': Icons.balance_outlined,
      },
      {
        'titulo': 'Interação',
        'cor': const Color(0xFFE8F5E9),
        'corTexto': const Color(0xFF81C784),
        'icone': Icons.people_outline,
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF2E6F8),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 12.0,
              ),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.arrow_back,
                      color: Color(0xFF8635D0),
                    ),
                    onPressed: () {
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
                  const Expanded(
                    child: Text(
                      'Descobertas',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF8635D0),
                      ),
                    ),
                  ),
                  const SizedBox(width: 48),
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
                child: AnimatedBuilder(
                  animation: AppState.instancia,
                  builder: (context, _) {
                    final totalDescobertas =
                        AppState.instancia.totalDescobertas;
                    final contagemCategorias =
                        AppState.instancia.contagemPorCategoria;
                    final ultimaDescoberta =
                        AppState.instancia.ultimaDescoberta;

                    return SingleChildScrollView(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Mapa de Necessidades e Preferências',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF2C2C2C),
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Um lugar para reunir o que você observa no cotidiano.',
                            style: TextStyle(
                              fontSize: 13,
                              color: Color(0xFF7A7A7A),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey.shade300),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.book_outlined,
                                  size: 16,
                                  color: Color(0xFF8635D0),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  '$totalDescobertas descoberta${totalDescobertas == 1 ? '' : 's'} registrada${totalDescobertas == 1 ? '' : 's'}',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF8635D0),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 24),
                          const Text(
                            'Explore por categoria',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF8635D0),
                            ),
                          ),
                          const SizedBox(height: 16),
                          GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 12,
                                  mainAxisSpacing: 12,
                                  childAspectRatio: 1.5,
                                ),
                            itemCount: categoriasDef.length,
                            itemBuilder: (context, index) {
                              final cat = categoriasDef[index];
                              final String titulo = cat['titulo'] as String;
                              final Color cor = cat['cor'] as Color;
                              final Color corTexto = cat['corTexto'] as Color;
                              final IconData icone = cat['icone'] as IconData;
                              final int qtd = contagemCategorias[titulo] ?? 0;

                              return GestureDetector(
                                onTap: () => _abrirDetalheCategoria(titulo),
                                child: Container(
                                  padding: const EdgeInsets.all(14),
                                  decoration: BoxDecoration(
                                    color: cor,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(icone, color: corTexto, size: 24),
                                      const Spacer(),
                                      Text(
                                        titulo,
                                        style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.bold,
                                          color: corTexto,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        '$qtd descoberta${qtd == 1 ? '' : 's'}',
                                        style: const TextStyle(
                                          fontSize: 11,
                                          color: Color(0xFF7A7A7A),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                          const SizedBox(height: 12),
                          GestureDetector(
                            onTap: () => _abrirDetalheCategoria('Conquistas'),
                            child: Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF3E5F5),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.emoji_events_outlined,
                                    color: Color(0xFF8635D0),
                                    size: 28,
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        const Text(
                                          'Conquistas',
                                          style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold,
                                            color: Color(0xFF8635D0),
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          '${contagemCategorias['Conquistas'] ?? 0} descoberta${(contagemCategorias['Conquistas'] ?? 0) == 1 ? '' : 's'}',
                                          style: const TextStyle(
                                            fontSize: 11,
                                            color: Color(0xFF7A7A7A),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const Icon(
                                    Icons.chevron_right,
                                    color: Color(0xFF8635D0),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          if (ultimaDescoberta != null) ...[
                            const SizedBox(height: 28),
                            const Text(
                              'Última descoberta',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF8635D0),
                              ),
                            ),
                            const SizedBox(height: 12),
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
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFE0F7FA),
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                        ),
                                        child: Text(
                                          ultimaDescoberta['categoria'] ??
                                              'Interesses',
                                          style: const TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.bold,
                                            color: Color(0xFF00ACC1),
                                          ),
                                        ),
                                      ),
                                      Text(
                                        ultimaDescoberta['data'] ??
                                            'Data indisponível',
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: Color(0xFF7A7A7A),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    'Missão: ${ultimaDescoberta['missao'] ?? 'Atividade'}',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFF7A7A7A),
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    ultimaDescoberta['titulo'] ??
                                        'Descoberta registrada',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF8635D0),
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Container(
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFE8F5E9)
                                          .withOpacity(0.5),
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: const Color(0xFF81C784)
                                            .withOpacity(0.4),
                                      ),
                                    ),
                                    child: Text(
                                      '“${ultimaDescoberta['descricao'] ?? ''}”',
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontStyle: FontStyle.italic,
                                        color: Color(0xFF2C2C2C),
                                        height: 1.3,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                          const SizedBox(height: 20),
                        ],
                      ),
                    );
                  },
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
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => JornadaScreen(
                          nomeResponsavel: widget.nomeResponsavel,
                          nomeCrianca: widget.nomeCrianca,
                          relacaoResponsavel: widget.relacaoResponsavel,
                        ),
                      ),
                    );
                  },
                ),
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: _abrirRegistrarDescoberta,
                  child: SizedBox(
                    width: 56,
                    height: 56,
                    child: Center(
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
                  ),
                ),
                _buildNavItem(
                  asset: 'assets/icone_busca.png',
                  label: 'Descobertas',
                  isSelected: _currentIndex == 2,
                  onTap: () => setState(() => _currentIndex = 2),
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
