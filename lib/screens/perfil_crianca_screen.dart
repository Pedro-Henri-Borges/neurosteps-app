import 'package:flutter/material.dart';

class PerfilCriancaScreen extends StatefulWidget {
  const PerfilCriancaScreen({super.key});

  @override
  State<PerfilCriancaScreen> createState() => _PerfilCriancaScreenState();
}

class _PerfilCriancaScreenState extends State<PerfilCriancaScreen> {
  final TextEditingController _childNameController = TextEditingController();
  final TextEditingController _birthDateController = TextEditingController();
  bool _isAdditionalInfoExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2E6F8), // Fundo lilás suave
      body: SafeArea(
        child: Column(
          children: [
            // Cabeçalho (Seta de voltar, Título e Barra de Progresso)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back, color: Color(0xFF8635D0)),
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
                  // Barra de Progresso (Passo 2 ativo com verde #C6E6B5)
                  Row(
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
                            color: const Color(0xFFC6E6B5),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // Card Branco Inferior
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
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF8635D0),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Campo Nome da Criança
                      const Text(
                        'Como podemos chamar sua criança?',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF4A4A4A),
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _childNameController,
                        decoration: InputDecoration(
                          hintText: '*Nome ou apelido',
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

                      const SizedBox(height: 20),

                      // Campo Data de Nascimento
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          Text(
                            'Data de nascimento',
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
                      const SizedBox(height: 8),
                      TextField(
                        controller: _birthDateController,
                        decoration: InputDecoration(
                          hintText: 'DD/MM/AAAA',
                          hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
                          suffixIcon: const Icon(Icons.calendar_today_outlined, color: Color(0xFF8A8A8A), size: 20),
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

                      const SizedBox(height: 20),

                      // Card de Informações Adicionais (Acordeão)
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _isAdditionalInfoExpanded = !_isAdditionalInfoExpanded;
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.blue.shade100, width: 1),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: const [
                                  Text(
                                    'Informações adicionais',
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF8635D0),
                                    ),
                                  ),
                                  Icon(Icons.keyboard_arrow_down, color: Color(0xFFC6E6B5)),
                                ],
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                'Você pode preencher agora ou deixar para depois.',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Color(0xFF7A7A7A),
                                ),
                              ),
                              if (_isAdditionalInfoExpanded) ...[
                                const SizedBox(height: 12),
                                const Text(
                                  'Campos adicionais para preenchimento...',
                                  style: TextStyle(fontSize: 13, color: Color(0xFF4A4A4A)),
                                ),
                              ]
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),

                      // Botão Continuar
                      SizedBox(
                        width: double.infinity,
                        height: 54,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFE818B), // Cor Coral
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
                              Icon(Icons.arrow_forward, size: 18, color: Colors.white),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      const Center(
                        child: Text(
                          'Você poderá editar essas informações depois.',
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF7A7A7A),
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