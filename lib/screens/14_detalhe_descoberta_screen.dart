import 'package:open_filex/open_filex.dart';
import '../app_state.dart';
import 'package:flutter/material.dart';

class DetalheDescobertaScreen extends StatelessWidget {
  final String nomeCrianca;
  final String categoria;
  final String data;
  final String horario;
  final String titulo;
  final String missao;
  final String etapaDescricao;
  final String descricao;
  final Map<String, String> midias;

  const DetalheDescobertaScreen({
    super.key,
    required this.nomeCrianca,
    required this.categoria,
    required this.data,
    required this.horario,
    required this.titulo,
    required this.missao,
    required this.etapaDescricao,
    required this.descricao,
    this.midias = const {},
  });

  Color _corCategoria(String cat) {
    switch (cat) {
      case 'Interesses':
        return const Color(0xFF00ACC1);
      case 'Comunicação':
      case 'Sensibilidades':
        return const Color(0xFFE57373);
      case 'Rotina':
        return const Color(0xFFFFB300);
      case 'Regulação':
      case 'Conquistas':
        return const Color(0xFF8635D0);
      case 'Interação':
        return const Color(0xFF81C784);
      default:
        return const Color(0xFF8635D0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final corCategoria = _corCategoria(categoria);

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
                  const Expanded(
                    child: Text(
                      'Detalhes da descoberta',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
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
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: corCategoria.withOpacity(0.12),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 6,
                                  height: 6,
                                  decoration: BoxDecoration(
                                    color: corCategoria,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  categoria,
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                    color: corCategoria,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey.shade300),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Text(
                              'Sobre $nomeCrianca',
                              style: const TextStyle(
                                fontSize: 11,
                                color: Color(0xFF7A7A7A),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        '$data às $horario',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF7A7A7A),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        titulo,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF8635D0),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Icon(
                            Icons.smartphone_outlined,
                            size: 14,
                            color: Colors.grey.shade500,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Salva neste dispositivo',
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFAF7FC),
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: Colors.grey.shade200,
                            width: 1,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'MISSÃO DE ORIGEM',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF7A7A7A),
                                letterSpacing: 0.6,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              missao,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF8635D0),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              etapaDescricao,
                              style: const TextStyle(
                                fontSize: 12,
                                color: Color(0xFF7A7A7A),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          Container(
                            width: 6,
                            height: 6,
                            decoration: const BoxDecoration(
                              color: Color(0xFFFFB300),
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            'O que foi observado',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF8635D0),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE8F5E9).withOpacity(0.5),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: const Color(0xFF81C784).withOpacity(0.4),
                          ),
                        ),
                        child: Text(
                          descricao.isEmpty
                              ? 'Descoberta registrada com mídia.'
                              : '“$descricao”',
                          style: const TextStyle(
                            fontSize: 14,
                            fontStyle: FontStyle.italic,
                            color: Color(0xFF2C2C2C),
                            height: 1.35,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Esta observação reflete um momento espontâneo e fica organizada no seu histórico de descobertas.',
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF7A7A7A),
                          height: 1.3,
                        ),
                      ),
                      if (midias['foto'] case final caminho?)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: Image.file(
                            AppState.instancia.arquivoDeMidia(caminho),
                            fit: BoxFit.contain,
                            errorBuilder: (_, __, ___) =>
                                const Text('Foto indisponível.'),
                          ),
                        ),
                      for (final item in midias.entries.where(
                        (item) => item.key != 'foto',
                      ))
                        ListTile(
                          leading: Icon(
                            item.key == 'audio'
                                ? Icons.headphones
                                : Icons.videocam_outlined,
                          ),
                          title: Text(
                            item.key == 'audio' ? 'Ouvir áudio' : 'Abrir vídeo',
                          ),
                          onTap: () async {
                            try {
                              final arquivo = AppState.instancia
                                  .arquivoDeMidia(item.value);
                              final resultado = await OpenFilex.open(
                                arquivo.path,
                              );
                              if (resultado.type == ResultType.done) return;
                            } catch (_) {}
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Não foi possível abrir o anexo.',
                                  ),
                              );
                            }
                          },
                        ),
                      const SizedBox(height: 32),
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context),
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
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.arrow_back, size: 16),
                              const SizedBox(width: 8),
                              Text(
                                'Voltar para $categoria',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Center(
                        child: Text(
                          'Informações salvas localmente neste dispositivo para seu acompanhamento familiar.',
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
