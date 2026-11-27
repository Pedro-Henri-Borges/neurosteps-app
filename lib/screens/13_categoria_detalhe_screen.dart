import 'package:flutter/material.dart';

import '../app_state.dart';
import '10_registrar_descoberta_screen.dart';
import '14_detalhe_descoberta_screen.dart';

class CategoriaDetalheScreen extends StatelessWidget {
  final String nomeResponsavel;
  final String nomeCrianca;
  final String relacaoResponsavel;
  final String categoria;

  const CategoriaDetalheScreen({
    super.key,
    required this.nomeResponsavel,
    required this.nomeCrianca,
    required this.relacaoResponsavel,
    required this.categoria,
  });

  String _getDescricaoCategoria(String cat) {
    switch (cat) {
      case 'Interesses':
        return 'As escolhas e curiosidades que você observou em $nomeCrianca.';
      case 'Comunicação':
        return 'Formas de expressão e como $nomeCrianca se comunica.';
      case 'Sensibilidades':
        return 'Reações a sons, texturas, luzes e ambientes de $nomeCrianca.';
      case 'Rotina':
        return 'Transições, previsibilidade e momentos do dia a dia.';
      case 'Regulação':
        return 'Estratégias de autorregulação e conforto emocional.';
      case 'Interação':
        return 'Relações com familiares, colegas e outras pessoas.';
      case 'Conquistas':
        return 'Novas habilidades e pequenos grandes passos.';
      default:
        return 'Observações registradas para esta categoria.';
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: AppState.instancia,
      builder: (context, _) {
        final descobertasFiltradas = AppState.instancia.descobertas.where((d) {
          final catItem = d['categoria']?.toString().toLowerCase() ?? '';
          return catItem == categoria.toLowerCase();
        }).toList();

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
                            categoria,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF8635D0),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _getDescricaoCategoria(categoria),
                            style: const TextStyle(
                              fontSize: 13,
                              color: Color(0xFF7A7A7A),
                              height: 1.3,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    width: 6,
                                    height: 6,
                                    decoration: const BoxDecoration(
                                      color: Color(0xFFFE818B),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    '${descobertasFiltradas.length} descoberta${descobertasFiltradas.length == 1 ? '' : 's'}',
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF8635D0),
                                    ),
                                  ),
                                ],
                              ),
                              const Text(
                                'Mais recentes primeiro',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF7A7A7A),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          descobertasFiltradas.isEmpty
                              ? Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 40.0,
                                  ),
                                  child: Center(
                                    child: Text(
                                      'Nenhuma descoberta registrada em $categoria ainda.',
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        color: Color(0xFF7A7A7A),
                                      ),
                                    ),
                                  ),
                                )
                              : ListView.builder(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: descobertasFiltradas.length,
                                  itemBuilder: (context, index) {
                                    final d = descobertasFiltradas[index];
                                    return GestureDetector(
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                DetalheDescobertaScreen(
                                                  nomeCrianca: nomeCrianca,
                                                  categoria:
                                                      d['categoria'] ??
                                                      categoria,
                                                  data:
                                                      d['data'] ??
                                                      'Data indisponível',
                                                  horario: d['horario'] ?? '',
                                                  titulo:
                                                      d['titulo'] ??
                                                      'Descoberta registrada',
                                                  missao:
                                                      d['missao'] ??
                                                      'Atividade',
                                                  etapaDescricao:
                                                      d['etapaDescricao'] ?? 'Etapa 1: Conhecendo a Criança',
                                                  descricao:
                                                      d['descricao'] ?? '',
                                                  midias:
                                                      (d['midias'] as Map?)
                                                          ?.cast<
                                                            String,
                                                            String
                                                          >() ??
                                                      const {},
                                                ),
                                          ),
                                        );
                                      },
                                      child: Container(
                                        margin: const EdgeInsets.only(
                                          bottom: 16,
                                        ),
                                        padding: const EdgeInsets.all(16),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                          border: Border.all(
                                            color: Colors.grey.shade200,
                                            width: 1,
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black.withOpacity(
                                                0.02,
                                              ),
                                              blurRadius: 8,
                                              offset: const Offset(0, 3),
                                            ),
                                          ],
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Row(
                                                  children: [
                                                    const Icon(
                                                      Icons
                                                          .calendar_today_outlined,
                                                      size: 14,
                                                      color: Color(0xFF7A7A7A),
                                                    ),
                                                    const SizedBox(width: 6),
                                                    Text(
                                                      '${d['data'] ?? 'Data indisponível'} às ${d['horario'] ?? ''}',
                                                      style: const TextStyle(
                                                        fontSize: 12,
                                                        color: Color(
                                                          0xFF7A7A7A,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                Container(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        horizontal: 10,
                                                        vertical: 4,
                                                      ),
                                                  decoration: BoxDecoration(
                                                    color: const Color(
                                                      0xFFE0F7FA,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          10,
                                                        ),
                                                  ),
                                                  child: Text(
                                                    d['missao'] ?? 'Atividade',
                                                    style: const TextStyle(
                                                      fontSize: 11,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: Color(0xFF00ACC1),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 10),
                                            Text(
                                              d['titulo'] ??
                                                  'Descoberta registrada',
                                              style: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold,
                                                color: Color(0xFF8635D0),
                                              ),
                                            ),
                                            const SizedBox(height: 10),
                                            Container(
                                              padding: const EdgeInsets.all(12),
                                              decoration: BoxDecoration(
                                                color: const Color(0xFFE8F5E9)
                                                    .withOpacity(0.5),
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                border: Border.all(
                                                  color: const Color(0xFF81C784)
                                                      .withOpacity(0.4),
                                                ),
                                              ),
                                              child: Text(
                                                '“${d['descricao'] ?? ''}”',
                                                style: const TextStyle(
                                                  fontSize: 13,
                                                  fontStyle: FontStyle.italic,
                                                  color: Color(0xFF2C2C2C),
                                                  height: 1.3,
                                                ),
                                              ),
                                            ),
                                            const SizedBox(height: 14),
                                            const Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.end,
                                              children: [
                                                Text(
                                                  'Ver detalhes',
                                                  style: TextStyle(
                                                    fontSize: 13,
                                                    fontWeight: FontWeight.bold,
                                                    color: Color(0xFFFE818B),
                                                  ),
                                                ),
                                                SizedBox(width: 4),
                                                Icon(
                                                  Icons.chevron_right,
                                                  size: 18,
                                                  color: Color(0xFFFE818B),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                ),
                          const SizedBox(height: 16),
                          SizedBox(
                            width: double.infinity,
                            height: 52,
                            child: OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                foregroundColor: const Color(0xFFFE818B),
                                side: const BorderSide(
                                  color: Color(0xFFFE818B),
                                  width: 1.5,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(26),
                                ),
                              ),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        RegistrarDescobertaScreen(
                                          nomeResponsavel: nomeResponsavel,
                                          nomeCrianca: nomeCrianca,
                                          relacaoResponsavel:
                                              relacaoResponsavel,
                                          tituloMissao: 'Nova descoberta',
                                          categoriaInicial: categoria,
                                          etapaDescricao: 'Registro livre',
                                        ),
                                  ),
                                );
                              },
                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.add,
                                    size: 18,
                                    color: Color(0xFFFE818B),
                                  ),
                                  SizedBox(width: 8),
                                  Text(
                                    'Registrar descoberta',
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Center(
                            child: Text(
                              'A nova observação será associada à categoria $categoria.',
                              style: const TextStyle(
                                fontSize: 11,
                                color: Color(0xFF8A8A8A),
                              ),
                              textAlign: TextAlign.center,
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
      },
    );
  }
}
