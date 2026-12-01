import '../app_state.dart';
import '../conta_local.dart';

import 'package:flutter/material.dart';

import '05_inicio_screen.dart';

class PerfilCriancaScreen extends StatefulWidget {
  final ContaLocal conta;
  final String nomeResponsavel;
  final String relacaoResponsavel;

  const PerfilCriancaScreen({
    super.key,
    required this.conta,
    required this.nomeResponsavel,
    this.relacaoResponsavel = 'Mãe',
  });

  @override
  State<PerfilCriancaScreen> createState() => _PerfilCriancaScreenState();
}

class _PerfilCriancaScreenState extends State<PerfilCriancaScreen> {
  bool _salvando = false;
  final TextEditingController _nomeCriancaController = TextEditingController();
  final TextEditingController _dataNascimentoController =
      TextEditingController();
  final TextEditingController _infoAdicionaisController =
      TextEditingController();

  bool _mostrarInformacoesAdicionais = false;

  @override
  void dispose() {
    _nomeCriancaController.dispose();
    _dataNascimentoController.dispose();
    _infoAdicionaisController.dispose();
    super.dispose();
  }

  // Função para abrir o calendário e formatar no padrão DD/MM/AAAA
  Future<void> _abrirCalendario(BuildContext context) async {
    final DateTime? dataEscolhida = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2010),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF8635D0), // Roxo principal do app
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Color(0xFF2C2C2C),
            ),
          ),
          child: child!,
        );
      },
    );

    if (dataEscolhida != null) {
      final dia = dataEscolhida.day.toString().padLeft(2, '0');
      final mes = dataEscolhida.month.toString().padLeft(2, '0');
      final ano = dataEscolhida.year.toString();

      setState(() {
        _dataNascimentoController.text = '$dia/$mes/$ano';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2E6F8), // Fundo roxo claro suave
      body: SafeArea(
        child: Column(
          children: [
            // Cabeçalho com botão voltar e barras de progresso
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 12.0,
              ),
              child: Column(
                children: [
                  Row(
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
                          'Sobre a criança',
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
                  const SizedBox(height: 12),
                  // Barras de progresso do topo
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 4,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Container(
                            height: 4,
                            decoration: BoxDecoration(
                              color: const Color(
                                0xFFB5E88E,
                              ), // Verde claro estilo Figma
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Conteúdo principal em container branco arredondado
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
                        'Quem vamos conhecer juntos?',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF5A2E88),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Campo: Nome da Criança
                      const Text(
                        'Como podemos chamar sua criança?',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF2C2C2C),
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _nomeCriancaController,
                        decoration: InputDecoration(
                          hintText: '*Nome ou apelido',
                          hintStyle: TextStyle(color: Colors.grey.shade400),
                          filled: true,
                          fillColor: const Color(0xFFFBF9FD),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 16,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide(color: Colors.grey.shade200),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide(color: Colors.grey.shade200),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: const BorderSide(
                              color: Color(0xFF8635D0),
                              width: 1.5,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Campo: Data de nascimento com Calendário
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          Text(
                            'Data de nascimento',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF2C2C2C),
                            ),
                          ),
                          Text(
                            'Opcional',
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF7A7A7A),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      GestureDetector(
                        onTap: () => _abrirCalendario(context),
                        child: AbsorbPointer(
                          child: TextField(
                            controller: _dataNascimentoController,
                            decoration: InputDecoration(
                              hintText: 'DD/MM/AAAA',
                              hintStyle: TextStyle(color: Colors.grey.shade400),
                              filled: true,
                              fillColor: const Color(0xFFFBF9FD),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 16,
                              ),
                              suffixIcon: IconButton(
                                icon: const Icon(
                                  Icons.calendar_today_outlined,
                                  color: Color(0xFF8635D0),
                                  size: 20,
                                ),
                                onPressed: () => _abrirCalendario(context),
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: BorderSide(
                                  color: Colors.grey.shade200,
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: BorderSide(
                                  color: Colors.grey.shade200,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: const BorderSide(
                                  color: Color(0xFF8635D0),
                                  width: 1.5,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Bloco Expansível: Informações adicionais
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _mostrarInformacoesAdicionais =
                                !_mostrarInformacoesAdicionais;
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFBF9FD),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Colors.grey.shade200),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    'Informações adicionais',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF2C2C2C),
                                    ),
                                  ),
                                  Icon(
                                    _mostrarInformacoesAdicionais
                                        ? Icons.keyboard_arrow_up
                                        : Icons.keyboard_arrow_down,
                                    color: const Color(0xFF81C784),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                'Você pode preencher agora ou deixar para depois.',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF7A7A7A),
                                ),
                              ),
                              if (_mostrarInformacoesAdicionais) ...[
                                const SizedBox(height: 12),
                                TextField(
                                  controller: _infoAdicionaisController,
                                  maxLines: 3,
                                  decoration: InputDecoration(
                                    hintText: 'Escreva alguma observação se desejar...',
                                    hintStyle: TextStyle(
                                      color: Colors.grey.shade400,
                                    ),
                                    filled: true,
                                    fillColor: Colors.white,
                                    contentPadding: const EdgeInsets.all(12),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide(
                                        color: Colors.grey.shade300,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 32),

                      // Botão Continuar
                      SizedBox(
                        width: double.infinity,
                        height: 54,
                        child: ElevatedButton(
                          onPressed: _salvando
                              ? null
                              : () async {
                                  final nomeCrianca = _nomeCriancaController
                                      .text
                                      .trim();
                                  if (nomeCrianca.isEmpty) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          'Informe um nome ou apelido.',
                                        ),
                                      ),
                                    );
                                    return;
                                  }
                                  setState(() => _salvando = true);
                                  try {
                                    await AppState.instancia.cadastrarConta(
                                      widget.conta,
                                      {
                                        'nomeResponsavel':
                                            widget.nomeResponsavel,
                                        'nomeCrianca': nomeCrianca,
                                        'dataNascimento':
                                            _dataNascimentoController.text,
                                        'observacoesPerfil':
                                            _infoAdicionaisController.text
                                                .trim(),
                                        'relacaoResponsavel':
                                            widget.relacaoResponsavel,
                                      },
                                    );
                                  } catch (_) {
                                    if (context.mounted) {
                                      setState(() => _salvando = false);
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                            'Não foi possível salvar o perfil.',
                                          ),
                                        ),
                                      );
                                    }
                                    return;
                                  }
                                  if (!context.mounted) return;
                                  Navigator.pushAndRemoveUntil(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => InicioScreen(
                                        nomeResponsavel: widget.nomeResponsavel,
                                        nomeCrianca: nomeCrianca,
                                        relacaoResponsavel:
                                            widget.relacaoResponsavel,
                                      ),
                                    ),
                                    (_) => false,
                                  );
                                },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(
                              0xFFFE818B,
                            ), // Cor Coral
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Continuar',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              SizedBox(width: 8),
                              Icon(
                                Icons.arrow_forward,
                                size: 18,
                                color: Colors.white,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Rodapé informativo
                      const Center(
                        child: Text(
                          'Você poderá editar essas informações depois.',
                          style: TextStyle(
                            fontSize: 12,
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
