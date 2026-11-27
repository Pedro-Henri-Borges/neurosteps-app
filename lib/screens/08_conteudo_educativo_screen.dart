import 'package:flutter/material.dart';

import '09_passo_a_passo_missao_screen.dart';

class ConteudoEducativoScreen extends StatelessWidget {
  final String nomeResponsavel;
  final String nomeCrianca;
  final String relacaoResponsavel;
  final String tituloMissao;

  const ConteudoEducativoScreen({
    super.key,
    required this.nomeResponsavel,
    this.nomeCrianca = 'Lia',
    this.relacaoResponsavel = 'Mãe',
    this.tituloMissao = 'Meu desenho favorito',
  });

  @override
  Widget build(BuildContext context) {
    final topicos = [
      {
        'cor': const Color(0xFF8635D0),
        'titulo': 'Dê espaço para escolher',
        'texto': 'Ofereça opções e permita que a criança explore livremente, sem direcionar suas escolhas.',
      },
      {
        'cor': const Color(0xFFFFB300),
        'titulo': 'Observe antes de interpretar',
        'texto': 'Perceba o que chama sua atenção, como participa e quais atividades prefere.',
      },
      {
        'cor': const Color(0xFF00ACC1),
        'titulo': 'Registre uma situação concreta',
        'texto': 'Anote o que aconteceu e como a criança reagiu. Esses registros ajudam a identificar preferências ao longo do tempo.',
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
                      // Ícone no topo
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: const Color(0xFFF2E6F8),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.bookmark_border,
                          color: Color(0xFF8635D0),
                          size: 20,
                        ),
                      ),
                      const SizedBox(height: 16),

                      const Text(
                        'Como observar interesses sem direcionar a escolha',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2C2C2C),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Descubra interesses no cotidiano.',
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFF7A7A7A),
                        ),
                      ),
                      const SizedBox(height: 24),

                      ...topicos.map((topico) {
                        final Color cor = topico['cor'] as Color;
                        final String titulo = topico['titulo'] as String;
                        final String texto = topico['texto'] as String;

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    width: 7,
                                    height: 7,
                                    decoration: BoxDecoration(
                                      color: cor,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    titulo,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF8635D0),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Padding(
                                padding: const EdgeInsets.only(left: 15),
                                child: Text(
                                  texto,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: Color(0xFF7A7A7A),
                                    height: 1.3,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),

                      const SizedBox(height: 12),

                      // Card final: "Que tal observar na prática?"
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFAF7FC),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: Colors.grey.shade200,
                            width: 1,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Que tal observar na prática?',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF8635D0),
                              ),
                            ),
                            const SizedBox(height: 8),
                            RichText(
                              text: TextSpan(
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: Color(0xFF4A4A4A),
                                  height: 1.4,
                                ),
                                children: [
                                  const TextSpan(text: 'Na missão '),
                                  TextSpan(
                                    text: tituloMissao,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const TextSpan(
                                    text: ', você poderá acompanhar as escolhas da criança em uma atividade do cotidiano.',
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 16),
                            SizedBox(
                              width: double.infinity,
                              height: 48,
                              child: ElevatedButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          PassoAPassoMissaoScreen(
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
                                  backgroundColor: const Color(0xFFB3EBF2),
                                  foregroundColor: const Color(0xFF8635D0),
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(24),
                                  ),
                                ),
                                child: const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      'Ir para a missão',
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
                            const SizedBox(height: 10),
                            SizedBox(
                              width: double.infinity,
                              height: 48,
                              child: OutlinedButton(
                                onPressed: () => Navigator.pop(context),
                                style: OutlinedButton.styleFrom(
                                  side: const BorderSide(
                                    color: Color(0xFF8635D0),
                                    width: 1,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(24),
                                  ),
                                ),
                                child: const Text(
                                  'Voltar à etapa',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF8635D0),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),
                      const Center(
                        child: Text(
                          'Este conteúdo é educativo e não substitui orientação profissional.',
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
