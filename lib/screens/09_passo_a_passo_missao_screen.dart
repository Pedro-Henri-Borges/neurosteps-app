import 'package:flutter/material.dart';

import '10_registrar_descoberta_screen.dart';

class PassoAPassoMissaoScreen extends StatelessWidget {
  final String nomeResponsavel;
  final String nomeCrianca;
  final String relacaoResponsavel;
  final String tituloMissao;

  const PassoAPassoMissaoScreen({
    super.key,
    required this.nomeResponsavel,
    this.nomeCrianca = 'Lia',
    this.relacaoResponsavel = 'Mãe',
    this.tituloMissao = 'Meu desenho favorito',
  });

  @override
  Widget build(BuildContext context) {
    final desenho = tituloMissao == 'Meu desenho favorito';
    final orientacao = switch (tituloMissao) {
      'Atividades favoritas' => 'Observe por qual atividade a criança começa, o que repete e quando decide parar.',
      'Brincadeiras e descobertas' => 'Observe quais brinquedos ou materiais a criança escolhe e como decide usá-los.',
      'O que desperta curiosidade' => 'Perceba para onde a criança dirige o olhar, o que explora ou sobre o que faz perguntas.',
      'Interesses do cotidiano' => 'Observe objetos e situações que atraem a atenção da criança em momentos diferentes da rotina.',
      _ => 'Perceba quais temas, cores e materiais despertam o interesse da criança durante o desenho.',
    };
    final passos = [
      if (desenho)
        'Ofereça papel e materiais de desenho, se a criança demonstrar interesse.'
      else
        'Escolha um momento espontâneo da rotina, sem direcionar a escolha da criança.',
      if (desenho)
        'Deixe que a criança escolha o que deseja desenhar ou mostrar.'
      else
        'Dê tempo e espaço para que a criança participe como preferir.',
      orientacao,
      'Registre o que aconteceu, onde aconteceu e como a criança indicou suas preferências.',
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
                      Text(
                        tituloMissao,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF8635D0),
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Uma pequena observação pode revelar um interesse especial.',
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFF7A7A7A),
                          height: 1.3,
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Card "O que observar?"
                      Container(
                        padding: const EdgeInsets.all(16),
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
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'O que observar?',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF2C2C2C),
                              ),
                            ),
                            SizedBox(height: 6),
                            Text(
                              orientacao,
                              style: TextStyle(
                                fontSize: 13,
                                color: Color(0xFF7A7A7A),
                                height: 1.3,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),
                      const Text(
                        'Passo a passo',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF8635D0),
                        ),
                      ),
                      const SizedBox(height: 12),

                      ...passos.map((passo) {
                        return Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: const Color(0xFFB3EBF2).withOpacity(0.35),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 24,
                                height: 24,
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.keyboard_arrow_down,
                                  size: 18,
                                  color: Color(0xFF00897B),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.only(top: 2),
                                  child: Text(
                                    passo,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: Color(0xFF2C2C2C),
                                      height: 1.35,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),

                      const SizedBox(height: 16),

                      // Nota lateral
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          border: Border(
                            left: BorderSide(
                              color: const Color(0xFF81C784),
                              width: 3,
                            ),
                          ),
                        ),
                        child: const Text(
                          'Não precisa acontecer tudo agora. Você pode observar no seu ritmo e voltar quando quiser.',
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF7A7A7A),
                            height: 1.35,
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),

                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => RegistrarDescobertaScreen(
                                  nomeResponsavel: nomeResponsavel,
                                  nomeCrianca: nomeCrianca,
                                  relacaoResponsavel: relacaoResponsavel,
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
                              borderRadius: BorderRadius.circular(26),
                            ),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Registrar descoberta',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(width: 8),
                              Icon(Icons.arrow_forward, size: 18),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(
                              color: Color(0xFFFE818B),
                              width: 1.2,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(26),
                            ),
                          ),
                          child: const Text(
                            'Fazer depois',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFFE818B),
                            ),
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
