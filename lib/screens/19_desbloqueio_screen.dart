import 'package:flutter/material.dart';

class DesbloqueioScreen extends StatefulWidget {
  final VoidCallback onDesbloqueado;

  const DesbloqueioScreen({
    super.key,
    required this.onDesbloqueado,
  });

  @override
  State<DesbloqueioScreen> createState() => _DesbloqueioScreenState();
}

class _DesbloqueioScreenState extends State<DesbloqueioScreen> {
  final TextEditingController _pinController = TextEditingController();
  bool _obscurePin = true;

  @override
  void dispose() {
    _pinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2E6F8),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: const Color(0xFFEDE7F6),
                    shape: BoxShape.circle,
                    border: Border.all(color: const Color(0xFF8635D0).withOpacity(0.2), width: 1.5),
                  ),
                  child: const Center(
                    child: Icon(Icons.lock_outline, color: Color(0xFF8635D0), size: 34),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'NeuroSteps',
                  style: TextStyle(fontSize: 14, color: Color(0xFF8A8A8A)),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Vamos continuar?',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF8635D0)),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Digite seu PIN para acessar suas descobertas.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 13, color: Color(0xFF7A7A7A)),
                ),
                const SizedBox(height: 28),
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
                      const Text(
                        'Seu PIN',
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Color(0xFF4A4A4A)),
                      ),
                      const SizedBox(height: 2),
                      const Text(
                        'Use os 6 dígitos que você cadastrou.',
                        style: TextStyle(fontSize: 11, color: Color(0xFF8A8A8A)),
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: _pinController,
                        keyboardType: TextInputType.number,
                        obscureText: _obscurePin,
                        maxLength: 6,
                        decoration: InputDecoration(
                          counterText: '${_pinController.text.length} / 6',
                          hintText: '••••••',
                          hintStyle: TextStyle(color: Colors.grey.shade400),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscurePin ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                              color: const Color(0xFF8A8A8A),
                              size: 20,
                            ),
                            onPressed: () => setState(() => _obscurePin = !_obscurePin),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.blue.shade100, width: 1),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: Color(0xFF8635D0), width: 1.5),
                          ),
                        ),
                        onChanged: (_) => setState(() {}),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: ElevatedButton(
                    onPressed: widget.onDesbloqueado,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFE818B),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Desbloquear', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        SizedBox(width: 8),
                        Icon(Icons.arrow_forward, size: 18),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: OutlinedButton.icon(
                    onPressed: widget.onDesbloqueado,
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFFE0E0E0), width: 1),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    ),
                    icon: const Icon(Icons.fingerprint, color: Color(0xFF8635D0), size: 20),
                    label: const Text(
                      'Usar biometria',
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF8635D0)),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'O PIN continua disponível como alternativa.',
                  style: TextStyle(fontSize: 11, color: Color(0xFF8A8A8A)),
                ),
                const SizedBox(height: 4),
                TextButton(
                  onPressed: () {},
                  child: const Text(
                    'Esqueci meu PIN',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Color(0xFF8635D0)),
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Nesta versão, não há recuperação por e-mail.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 11, color: Color(0xFF8A8A8A)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}