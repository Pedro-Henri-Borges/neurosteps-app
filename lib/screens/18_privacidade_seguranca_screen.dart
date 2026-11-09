import 'package:flutter/material.dart';
import '../app_state.dart';

class PrivacidadeSegurancaScreen extends StatefulWidget {
  const PrivacidadeSegurancaScreen({super.key});

  @override
  State<PrivacidadeSegurancaScreen> createState() => _PrivacidadeSegurancaScreenState();
}

class _PrivacidadeSegurancaScreenState extends State<PrivacidadeSegurancaScreen> {
  bool _usarBiometria = false;

  Future<void> _confirmarApagarTudo() async {
    final confirmou = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          'Apagar todos os dados?',
          style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF8635D0)),
        ),
        content: const Text(
          'Isso vai apagar todas as descobertas registradas neste dispositivo. Essa ação não pode ser desfeita.',
          style: TextStyle(fontSize: 13, color: Color(0xFF4A4A4A)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar', style: TextStyle(color: Color(0xFF8A8A8A))),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Apagar', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );

    if (confirmou == true) {
      AppState.instancia.limparTudo();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Todos os dados foram apagados.'),
            backgroundColor: Color(0xFF8635D0),
          ),
        );
      }
    }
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
                      'Privacidade e segurança',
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
                      const Text(
                        'Gerencie o acesso ao aplicativo e entenda onde suas informações ficam.',
                        style: TextStyle(fontSize: 14, color: Color(0xFF7A7A7A), height: 1.4),
                      ),
                      const SizedBox(height: 24),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: Colors.grey.shade200, width: 1),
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
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFE0F7FA),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: const Icon(Icons.shield_outlined, color: Color(0xFF00ACC1), size: 20),
                                    ),
                                    const SizedBox(width: 10),
                                    const Text(
                                      'Proteção de acesso',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF2C2C2C),
                                      ),
                                    ),
                                  ],
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFE8F5E9),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Text(
                                    'PIN ativado',
                                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF00897B)),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Seu PIN é solicitado para acessar o aplicativo neste dispositivo.',
                              style: TextStyle(fontSize: 12, color: Color(0xFF7A7A7A), height: 1.3),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: const [
                                Expanded(
                                  child: Text(
                                    'Alterar PIN',
                                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Color(0xFF8635D0)),
                                  ),
                                ),
                                Icon(Icons.chevron_right, color: Color(0xFFFE818B), size: 20),
                              ],
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              'Desativar proteção',
                              style: TextStyle(fontSize: 13, color: Color(0xFF8A8A8A)),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: Colors.grey.shade200, width: 1),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: const Color(0xFFE0F7FA),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(Icons.fingerprint, color: Color(0xFF00ACC1), size: 20),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  Text(
                                    'Usar biometria',
                                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF2C2C2C)),
                                  ),
                                  SizedBox(height: 2),
                                  Text(
                                    'Use a biometria do dispositivo para acessar o aplicativo.',
                                    style: TextStyle(fontSize: 11, color: Color(0xFF7A7A7A), height: 1.3),
                                  ),
                                  SizedBox(height: 2),
                                  Text(
                                    'O PIN continuará disponível como alternativa.',
                                    style: TextStyle(fontSize: 11, color: Color(0xFF7A7A7A)),
                                  ),
                                ],
                              ),
                            ),
                            Switch(
                              value: _usarBiometria,
                              onChanged: (v) => setState(() => _usarBiometria = v),
                              activeColor: const Color(0xFF8635D0),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: Colors.grey.shade200, width: 1),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFFF9C4),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: const Icon(Icons.smartphone_outlined, color: Color(0xFFFFB300), size: 20),
                                ),
                                const SizedBox(width: 10),
                                const Text(
                                  'Seus dados neste dispositivo',
                                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF2C2C2C)),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Seu perfil e os registros da criança ficam armazenados neste dispositivo.',
                              style: TextStyle(fontSize: 12, color: Color(0xFF7A7A7A), height: 1.3),
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              'Nesta versão, não há sincronização nem backup na nuvem.',
                              style: TextStyle(fontSize: 12, color: Color(0xFF7A7A7A), height: 1.3),
                            ),
                            const SizedBox(height: 12),
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFF3E0),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Icon(Icons.info_outline, size: 16, color: Color(0xFFFF8A65)),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      'Desinstalar o aplicativo ou limpar seus dados pode causar a perda dos registros.',
                                      style: TextStyle(fontSize: 11, color: Colors.orange.shade800, height: 1.3),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'Apagar dados',
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF2C2C2C)),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Apague o perfil, os registros e as configurações salvos neste aplicativo.',
                        style: TextStyle(fontSize: 12, color: Color(0xFF7A7A7A), height: 1.3),
                      ),
                      const SizedBox(height: 14),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: OutlinedButton.icon(
                          onPressed: _confirmarApagarTudo,
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Colors.red, width: 1.2),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                          ),
                          icon: const Icon(Icons.delete_outline, color: Colors.red, size: 18),
                          label: const Text(
                            'Apagar todos os dados',
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.red),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Center(
                        child: Text(
                          'Essa ação não pode ser desfeita.',
                          style: TextStyle(fontSize: 11, color: Color(0xFF8A8A8A)),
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