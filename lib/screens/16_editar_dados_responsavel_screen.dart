import 'package:flutter/material.dart';

class EditarDadosResponsavelScreen extends StatefulWidget {
  final String nomeResponsavel;
  final String nomeCrianca;
  final String relacaoResponsavel;

  const EditarDadosResponsavelScreen({
    super.key,
    required this.nomeResponsavel,
    required this.nomeCrianca,
    required this.relacaoResponsavel,
  });

  @override
  State<EditarDadosResponsavelScreen> createState() => _EditarDadosResponsavelScreenState();
}

class _EditarDadosResponsavelScreenState extends State<EditarDadosResponsavelScreen> {
  late TextEditingController _nomeController;
  String? _relacaoSelecionada;

  final List<String> _relacoes = const [
    'Mãe',
    'Pai',
    'Cuidador(a)',
    'Outro familiar',
    'Outra relação',
  ];

  @override
  void initState() {
    super.initState();
    _nomeController = TextEditingController(text: widget.nomeResponsavel);
    _relacaoSelecionada = widget.relacaoResponsavel;
  }

  @override
  void dispose() {
    _nomeController.dispose();
    super.dispose();
  }

  void _salvar() {
    if (_nomeController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Digite como podemos chamar você.'),
          backgroundColor: Color(0xFF8635D0),
        ),
      );
      return;
    }

    Navigator.pop(context, {
      'nomeResponsavel': _nomeController.text.trim(),
      'relacaoResponsavel': _relacaoSelecionada ?? widget.relacaoResponsavel,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2E6F8),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Color(0xFF8635D0)),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Expanded(
                    child: Text(
                      'Dados do responsável',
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
                      Text(
                        'Atualize como podemos chamar você e sua relação com ${widget.nomeCrianca}.',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF7A7A7A),
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          Text(
                            'Como podemos chamar você?',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF4A4A4A),
                            ),
                          ),
                          Text(
                            'Obrigatório',
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF8A8A8A),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _nomeController,
                        decoration: InputDecoration(
                          hintText: 'Seu nome ou apelido',
                          hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.blue.shade100, width: 1),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: Color(0xFF8635D0), width: 1.5),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          Text(
                            'Qual é sua relação com a criança?',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF4A4A4A),
                            ),
                          ),
                          Text(
                            'Opcional',
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF8A8A8A),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      ..._relacoes.map((relacao) {
                        final bool selecionado = _relacaoSelecionada == relacao;
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              _relacaoSelecionada = selecionado ? null : relacao;
                            });
                          },
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 10),
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                            decoration: BoxDecoration(
                              color: selecionado ? const Color(0xFFF2E6F8) : Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: selecionado ? const Color(0xFF8635D0) : Colors.blue.shade50,
                                width: selecionado ? 1.5 : 1,
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  relacao,
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: selecionado ? const Color(0xFF8635D0) : const Color(0xFF4A4A4A),
                                  ),
                                ),
                                if (selecionado)
                                  const Icon(Icons.check_circle, color: Color(0xFF8635D0), size: 20)
                                else
                                  Icon(Icons.circle_outlined, color: Colors.grey.shade300, size: 20),
                              ],
                            ),
                          ),
                        );
                      }),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: TextButton.icon(
                          onPressed: () => setState(() => _relacaoSelecionada = null),
                          icon: const Icon(Icons.close, size: 16, color: Color(0xFF8A8A8A)),
                          label: const Text(
                            'Limpar seleção',
                            style: TextStyle(fontSize: 13, color: Color(0xFF8A8A8A)),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        height: 54,
                        child: ElevatedButton(
                          onPressed: _salvar,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFE818B),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          child: const Text(
                            'Salvar alterações',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        height: 54,
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Color(0xFFE0E0E0), width: 1),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          child: const Text(
                            'Cancelar',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF8635D0),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Center(
                        child: Text(
                          'As alterações serão aplicadas ao perfil neste dispositivo.',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 12, color: Color(0xFF7A7A7A)),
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