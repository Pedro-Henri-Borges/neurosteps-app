import 'package:flutter/material.dart';

import '../conta_local.dart';
import '03_perfil_crianca_screen.dart';

class DadosResponsavelScreen extends StatefulWidget {
  const DadosResponsavelScreen({super.key, required this.conta});

  final ContaLocal conta;

  @override
  State<DadosResponsavelScreen> createState() => _DadosResponsavelScreenState();
}

class _DadosResponsavelScreenState extends State<DadosResponsavelScreen> {
  final TextEditingController _nameController = TextEditingController();
  String _relacaoSelecionada = 'Mãe';

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
                      const Text(
                        'Sobre você',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF8635D0),
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Como gostaria de ser chamado(a) no aplicativo?',
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF7A7A7A),
                        ),
                      ),
                      const SizedBox(height: 24),
                      TextField(
                        controller: _nameController,
                        decoration: InputDecoration(
                          hintText: 'Digite seu nome ou apelido',
                          hintStyle: TextStyle(color: Colors.grey.shade400),
                          filled: true,
                          fillColor: const Color(0xFFF9F5FC),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 16,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide.none,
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
                      const Text(
                        'Qual sua relação com a criança?',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2C2C2C),
                        ),
                      ),
                      const SizedBox(height: 12),
                      _buildRadioOption('Mãe'),
                      const SizedBox(height: 8),
                      _buildRadioOption('Pai'),
                      const SizedBox(height: 8),
                      _buildRadioOption('Responsável legal'),
                      const SizedBox(height: 8),
                      _buildRadioOption('Outro familiar ou cuidador(a)'),
                      const SizedBox(height: 32),
                      SizedBox(
                        width: double.infinity,
                        height: 54,
                        child: ElevatedButton(
                          onPressed: () {
                            final nome = _nameController.text.trim();
                            if (nome.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Informe seu nome ou apelido.'),
                                ),
                              );
                              return;
                            }

                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => PerfilCriancaScreen(
                                  conta: widget.conta,
                                  nomeResponsavel: nome,
                                  relacaoResponsavel: _relacaoSelecionada,
                                ),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFE818B),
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

  Widget _buildRadioOption(String titulo) {
    final bool selecionado = _relacaoSelecionada == titulo;
    return GestureDetector(
      onTap: () {
        setState(() {
          _relacaoSelecionada = titulo;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: selecionado
              ? const Color(0xFFF2E6F8).withOpacity(0.5)
              : const Color(0xFFF9F5FC),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selecionado ? const Color(0xFF8635D0) : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            SizedBox(
              height: 20,
              width: 20,
              child: Radio<String>(
                value: titulo,
                groupValue: _relacaoSelecionada,
                activeColor: const Color(0xFF8635D0),
                onChanged: (String? value) {
                  if (value != null) {
                    setState(() {
                      _relacaoSelecionada = value;
                    });
                  }
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                titulo,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: selecionado ? FontWeight.bold : FontWeight.normal,
                  color: const Color(0xFF2C2C2C),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
