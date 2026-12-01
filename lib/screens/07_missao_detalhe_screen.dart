import 'package:flutter/material.dart';

import '../app_state.dart';
import '08_conteudo_educativo_screen.dart';
import '09_passo_a_passo_missao_screen.dart';

class MissaoDetalheScreen extends StatelessWidget {
  final String nomeResponsavel;
  final String nomeCrianca;
  final String relacaoResponsavel;
  final String tituloMissao;

  const MissaoDetalheScreen({
    super.key,
    required this.nomeResponsavel,
    this.nomeCrianca = 'Maria',
    this.relacaoResponsavel = 'Mãe',
    this.tituloMissao = 'Meu desenho favorito',
  });

  @override
  Widget build(BuildContext context) {
    final missoes = [
      {
        'icone': Icons.palette_outlined,
        'titulo': 'Meu desenho favorito',
        'subtitulo':
            'Observe o que chama a atenção dela quando desenha livremente.',
      },
      {
        'icone': Icons.star_outline,
        'titulo': 'Atividades favoritas',
        'subtitulo': 'Quais atividades ela escolhe e gosta de repetir.',
      },
      {
        'icone': Icons.toys_outlined,
        'titulo': 'Brincadeiras e descobertas',
        'subtitulo': 'Quais brinquedos e materiais ela escolhe.',
      },
      {
        'icone': Icons.lightbulb_outline,
        'titulo': 'O que desperta curiosidade',
        'subtitulo': 'Perceba o que faz ela se interessar ou fazer perguntas.',
      },
      {
        'icone': Icons.explore_outlined,
        'titulo': 'Interesses do cotidiano',
        'subtitulo':
            'Perceba quais objetos e situações despertam a atenção dela.',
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
                    onPressed: () => Navigator.pop(context),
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
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFEBEE),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'Em exploração',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFFE818B),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Conhecendo a Criança',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF8635D0),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Descubra interesses e preferências de $nomeCrianca no cotidiano.',
                        style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFF7A7A7A),
                          height: 1.3,
                        ),
                      ),
                      const SizedBox(height: 16),
                      AnimatedBuilder(
                        animation: AppState.instancia,
                        builder: (context, _) {
                          final feitas =
                              AppState.instancia.missoesComRegistroEtapa1;
                          final progresso = AppState.instancia.progressoEtapa1;
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '$feitas de ${AppState.totalMissoesEtapa1} missões com registro',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF2C2C2C),
                                ),
                              ),
                              const SizedBox(height: 8),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(4),
                                child: LinearProgressIndicator(
                                  value: progresso,
                                  backgroundColor: Colors.grey.shade200,
                                  valueColor:
                                      const AlwaysStoppedAnimation<Color>(
                                        Color(0xFFFE818B),
                                      ),
                                  minHeight: 6,
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 28),
                      const Text(
                        'Para aprender',
                        style: TextStyle(
                          fontSize: 16,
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
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 44,
                                  height: 44,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF2E6F8),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Icon(
                                    Icons.menu_book_outlined,
                                    color: Color(0xFF8635D0),
                                    size: 22,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: const [
                                      Text(
                                        'Como observar interesses sem direcionar a escolha',
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFF2C2C2C),
                                        ),
                                      ),
                                      SizedBox(height: 4),
                                      Text(
                                        'Um convite para acompanhar as escolhas da criança com atenção e curiosidade.',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Color(0xFF7A7A7A),
                                          height: 1.3,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            SizedBox(
                              width: double.infinity,
                              height: 44,
                              child: ElevatedButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          ConteudoEducativoScreen(
                                            nomeResponsavel: nomeResponsavel,
                                            nomeCrianca: nomeCrianca,
                                            relacaoResponsavel:
                                                relacaoResponsavel,
                                            tituloMissao: tituloMissao,
                                          ),
                                    ),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFFFE818B),
                                  foregroundColor: Colors.white,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(22),
                                  ),
                                ),
                                child: const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      'Ler conteúdo',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    SizedBox(width: 6),
                                    Icon(Icons.arrow_forward, size: 16),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 28),
                      const Text(
                        'Para observar',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF8635D0),
                        ),
                      ),
                      const SizedBox(height: 12),
                      AnimatedBuilder(
                        animation: AppState.instancia,
                        builder: (context, _) {
                          final registradas = AppState.instancia.descobertas
                              .map((d) => d['missao'])
                              .toSet();

                          return Column(
                            children: missoes.map((missao) {
                              final IconData icone =
                                  missao['icone'] as IconData;
                              final String titulo = missao['titulo'] as String;
                              final String subtitulo =
                                  missao['subtitulo'] as String;
                              final bool jaRegistrada = registradas.contains(
                                titulo,
                              );

                              return Container(
                                margin: const EdgeInsets.only(bottom: 12),
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(18),
                                  border: Border.all(
                                    color: Colors.grey.shade200,
                                    width: 1,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.02),
                                      blurRadius: 6,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            PassoAPassoMissaoScreen(
                                              nomeResponsavel: nomeResponsavel,
                                              nomeCrianca: nomeCrianca,
                                              relacaoResponsavel:
                                                  relacaoResponsavel,
                                              tituloMissao: titulo,
                                            ),
                                      ),
                                    );
                                  },
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 44,
                                        height: 44,
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFF2E6F8),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        child: Icon(
                                          icone,
                                          color: const Color(0xFF8635D0),
                                          size: 22,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                Flexible(
                                                  child: Text(
                                                    titulo,
                                                    style: const TextStyle(
                                                      fontSize: 14,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: Color(0xFF8635D0),
                                                    ),
                                                  ),
                                                ),
                                                if (jaRegistrada) ...[
                                                  const SizedBox(width: 6),
                                                  const Icon(
                                                    Icons.check_circle,
                                                    size: 14,
                                                    color: Color(0xFF00897B),
                                                  ),
                                                ],
                                              ],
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
                                      const Icon(
                                        Icons.chevron_right,
                                        color: Color(0xFFFE818B),
                                        size: 20,
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }).toList(),
                          );
                        },
                      ),
                      const SizedBox(height: 12),
                      const Center(
                        child: Text(
                          'Você pode voltar às missões e registrar novas descobertas quando quiser.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 11,
                            color: Color(0xFF8A8A8A),
                          ),
                        ),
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
    );
  }
}
