import 'package:flutter/material.dart';

import '../app_state.dart';
import '06_jornada_screen.dart';
import '12_descobertas_screen.dart';
import '15_perfil_screen.dart';
import '07_missao_detalhe_screen.dart';
import '10_registrar_descoberta_screen.dart';
import '14_detalhe_descoberta_screen.dart';

class InicioScreen extends StatefulWidget {
  final String nomeResponsavel;
  final String nomeCrianca;
  final String relacaoResponsavel;

  const InicioScreen({
    super.key,
    required this.nomeResponsavel,
    this.nomeCrianca = 'Maria',
    this.relacaoResponsavel = 'Mãe',
  });

  @override
  State<InicioScreen> createState() => _InicioScreenState();
}

class _InicioScreenState extends State<InicioScreen> {
  int _currentIndex = 0;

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

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> missaoSugerida = {
      'titulo': 'Meu desenho favorito',
      'subtitulo':
          'Observe o que chama a atenção dela quando desenha livremente.',
    };

    return Scaffold(
      backgroundColor: const Color(0xFFF2E6F8),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Olá, ${widget.nomeResponsavel}',
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF8635D0),
                        ),
                      ),
                      const SizedBox(height: 2),
                      const Text(
                        'Vamos descobrir algo novo?',
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFF7A7A7A),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: IconButton(
                      icon: const Icon(
                        Icons.notifications_none,
                        color: Color(0xFF8635D0),
                        size: 20,
                      ),
                      onPressed: () {},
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
                child: AnimatedBuilder(
                  animation: AppState.instancia,
                  builder: (context, _) {
                    final feitas = AppState.instancia.missoesComRegistroEtapa1;
                    final progresso = AppState.instancia.progressoEtapa1;
                    final ultima = AppState.instancia.ultimaDescoberta;

                    return SingleChildScrollView(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            '• Sua Jornada',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF8635D0),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Container(
                            padding: const EdgeInsets.all(18),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFAF7FC),
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(color: Colors.grey.shade200),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'Cada passo é uma descoberta',
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFF2C2C2C),
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      const Text(
                                        'Aprenda e observe no seu ritmo.',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Color(0xFF7A7A7A),
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                      Container(
                                        padding: const EdgeInsets.all(12),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFE0F7FA),
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            const Text(
                                              'Conhecendo a criança',
                                              style: TextStyle(
                                                fontSize: 13,
                                                fontWeight: FontWeight.bold,
                                                color: Color(0xFF00ACC1),
                                              ),
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              '$feitas de ${AppState.totalMissoesEtapa1} missões com registro',
                                              style: const TextStyle(
                                                fontSize: 11,
                                                color: Color(0xFF7A7A7A),
                                              ),
                                            ),
                                            const SizedBox(height: 8),
                                            ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                              child: LinearProgressIndicator(
                                                value: progresso,
                                                backgroundColor: Colors.white,
                                                valueColor:
                                                    const AlwaysStoppedAnimation<
                                                      Color
                                                    >(Color(0xFF00ACC1)),
                                                minHeight: 6,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(height: 14),
                                      SizedBox(
                                        width: double.infinity,
                                        height: 46,
                                        child: ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: const Color(
                                              0xFFFE818B,
                                            ),
                                            foregroundColor: Colors.white,
                                            elevation: 0,
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(23),
                                            ),
                                          ),
                                          onPressed: () {
                                            Navigator.pushReplacement(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) =>
                                                    JornadaScreen(
                                                      nomeResponsavel: widget
                                                          .nomeResponsavel,
                                                      nomeCrianca:
                                                          widget.nomeCrianca,
                                                      relacaoResponsavel: widget
                                                          .relacaoResponsavel,
                                                    ),
                                              ),
                                            );
                                          },
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: const [
                                              Text(
                                                'Continuar jornada',
                                                style: TextStyle(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              SizedBox(width: 8),
                                              Icon(
                                                Icons.arrow_forward,
                                                size: 16,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 24),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Para observar',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF8635D0),
                                ),
                              ),
                              const Text(
                                'Missão sugerida',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF7A7A7A),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: const Color(0xFFFFCDD2),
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
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 48,
                                  height: 48,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF3E5F5),
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: const Icon(
                                    Icons.palette_outlined,
                                    color: Color(0xFF8635D0),
                                    size: 26,
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        missaoSugerida['titulo']!,
                                        style: const TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFF8635D0),
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        missaoSugerida['subtitulo']!,
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: Color(0xFF7A7A7A),
                                          height: 1.3,
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                      Align(
                                        alignment: Alignment.centerRight,
                                        child: SizedBox(
                                          height: 36,
                                          child: OutlinedButton(
                                            style: OutlinedButton.styleFrom(
                                              foregroundColor: const Color(
                                                0xFFFE818B,
                                              ),
                                              side: const BorderSide(
                                                color: Color(0xFFFE818B),
                                                width: 1.2,
                                              ),
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(18),
                                              ),
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 14,
                                                  ),
                                            ),
                                            onPressed: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      MissaoDetalheScreen(
                                                        nomeResponsavel: widget
                                                            .nomeResponsavel,
                                                        nomeCrianca:
                                                            widget.nomeCrianca,
                                                        relacaoResponsavel: widget
                                                            .relacaoResponsavel,
                                                        tituloMissao:
                                                            missaoSugerida['titulo']!,
                                                      ),
                                                ),
                                              );
                                            },
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: const [
                                                Text(
                                                  'Ver missão',
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                                SizedBox(width: 4),
                                                Icon(
                                                  Icons.arrow_forward,
                                                  size: 14,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (ultima != null) ...[
                            const SizedBox(height: 28),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Últimas descobertas',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF8635D0),
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => DescobertasScreen(
                                          nomeResponsavel:
                                              widget.nomeResponsavel,
                                          nomeCrianca: widget.nomeCrianca,
                                          relacaoResponsavel:
                                              widget.relacaoResponsavel,
                                        ),
                                      ),
                                    );
                                  },
                                  child: const Text(
                                    'Ver descobertas >',
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF8635D0),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        DetalheDescobertaScreen(
                                          nomeCrianca: widget.nomeCrianca,
                                          categoria:
                                              ultima['categoria'] ??
                                              'Interesses',
                                          data:
                                              ultima['data'] ??
                                              'Data indisponível',
                                          horario: ultima['horario'] ?? '',
                                          titulo:
                                              ultima['titulo'] ??
                                              'Descoberta registrada',
                                          missao:
                                              ultima['missao'] ?? 'Atividade',
                                          etapaDescricao:
                                              ultima['etapaDescricao'] ??
                                              'Etapa 1: Conhecendo a Criança',
                                          descricao: ultima['descricao'] ?? '',
                                          midias:
                                              (ultima['midias'] as Map?)
                                                  ?.cast<String, String>() ??
                                              const {},
                                        ),
                                  ),
                                );
                              },
                              child: Container(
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
                                            ultima['categoria'] ?? 'Interesses',
                                            style: const TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.bold,
                                              color: Color(0xFF00ACC1),
                                            ),
                                          ),
                                        ),
                                        Text(
                                          ultima['data'] ?? 'Data indisponível',
                                          style: const TextStyle(
                                            fontSize: 12,
                                            color: Color(0xFF7A7A7A),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      ultima['titulo'] ??
                                          'Descoberta registrada',
                                      style: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF8635D0),
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    Container(
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFB3EBF2)
                                            .withOpacity(0.3),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Text(
                                        '“${ultima['descricao'] ?? ''}”',
                                        style: const TextStyle(
                                          fontSize: 13,
                                          fontStyle: FontStyle.italic,
                                          color: Color(0xFF4A4A4A),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                          const SizedBox(height: 24),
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
                  onTap: () => setState(() => _currentIndex = 0),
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
