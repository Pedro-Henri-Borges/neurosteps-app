import 'package:flutter/material.dart';

class NotificacoesScreen extends StatefulWidget {
  const NotificacoesScreen({super.key});

  @override
  State<NotificacoesScreen> createState() => _NotificacoesScreenState();
}

class _NotificacoesScreenState extends State<NotificacoesScreen> {
  bool _receberLembretes = false;
  String _horario = '07:00 PM';

  final List<String> _diasSemana = const ['Seg', 'Ter', 'Qua', 'Qui', 'Sex', 'Sáb', 'Dom'];
  final Set<String> _diasSelecionados = {'Qua'};

  Future<void> _abrirSeletorHorario() async {
    final TimeOfDay? horarioEscolhido = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 19, minute: 0),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF8635D0),
              onPrimary: Colors.white,
              onSurface: Color(0xFF4A4A4A),
            ),
          ),
          child: child!,
        );
      },
    );

    if (horarioEscolhido != null) {
      setState(() {
        _horario = horarioEscolhido.format(context);
      });
    }
  }

  void _salvar() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Preferências de notificação salvas.'),
        backgroundColor: Color(0xFF8635D0),
      ),
    );
    Navigator.pop(context);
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
                      'Notificações',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF8635D0)),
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
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(height: 8),
                      Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          color: const Color(0xFFEDE7F6),
                          shape: BoxShape.circle,
                        ),
                        child: const Center(
                          child: Icon(Icons.notifications_none, color: Color(0xFF8635D0), size: 30),
                        ),
                      ),
                      const SizedBox(height: 14),
                      const Text(
                        'Um lembrete no seu ritmo',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF8635D0)),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Escolha quando receber um convite para observar ou registrar uma descoberta.',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 13, color: Color(0xFF7A7A7A), height: 1.4),
                      ),
                      const SizedBox(height: 24),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(color: Colors.grey.shade200, width: 1),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Receber lembretes',
                                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF2C2C2C)),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      _receberLembretes ? 'Ativado' : 'Desativado',
                                      style: const TextStyle(fontSize: 12, color: Color(0xFF7A7A7A)),
                                    ),
                                    const SizedBox(height: 4),
                                    const Text(
                                      'Você pode mudar os dias e o horário ou desativar quando quiser.',
                                      style: TextStyle(fontSize: 11, color: Color(0xFF8A8A8A), height: 1.3),
                                    ),
                                  ],
                                ),
                              ),
                              Switch(
                                value: _receberLembretes,
                                onChanged: (v) => setState(() => _receberLembretes = v),
                                activeColor: const Color(0xFF8635D0),
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (_receberLembretes) ...[
                        const SizedBox(height: 16),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFF3E0),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.info_outline, size: 16, color: Color(0xFFFF8A65)),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    'Ative os lembretes para ajustar os dias e o horário.',
                                    style: TextStyle(fontSize: 11, color: Colors.orange.shade800),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                      const SizedBox(height: 20),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: const Text(
                          'Dias da semana',
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF2C2C2C)),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: _diasSemana.map((dia) {
                          final bool selecionado = _diasSelecionados.contains(dia);
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                if (selecionado) {
                                  _diasSelecionados.remove(dia);
                                } else {
                                  _diasSelecionados.add(dia);
                                }
                              });
                            },
                            child: Container(
                              width: 52,
                              height: 44,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: selecionado ? const Color(0xFFB3EBF2) : const Color(0xFFF2E6F8),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Text(
                                dia,
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                  color: selecionado ? const Color(0xFF006064) : const Color(0xFF8635D0),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 20),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: const Text(
                          'Horário',
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF2C2C2C)),
                        ),
                      ),
                      const SizedBox(height: 8),
                      GestureDetector(
                        onTap: _abrirSeletorHorario,
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.blue.shade100, width: 1),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.access_time, size: 18, color: Color(0xFF8A8A8A)),
                              const SizedBox(width: 10),
                              Text(_horario, style: const TextStyle(fontSize: 14, color: Color(0xFF2C2C2C))),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: const Text(
                          'Exemplo de lembrete',
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF2C2C2C)),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF9C4),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(6),
                              decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                              child: const Icon(Icons.notifications, size: 16, color: Color(0xFFFFB300)),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: const [
                                      Text(
                                        'NeuroSteps',
                                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Color(0xFF2C2C2C)),
                                      ),
                                      Text('Agora', style: TextStyle(fontSize: 11, color: Color(0xFF8A8A8A))),
                                    ],
                                  ),
                                  const SizedBox(height: 2),
                                  const Text(
                                    'Que tal reservar um momento para uma nova descoberta?',
                                    style: TextStyle(fontSize: 12, color: Color(0xFF4A4A4A), height: 1.3),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 28),
                      SizedBox(
                        width: double.infinity,
                        height: 54,
                        child: ElevatedButton(
                          onPressed: _salvar,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFE818B),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                          ),
                          child: const Text(
                            'Salvar preferências',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Os lembretes são opcionais. Sua jornada continua no seu ritmo.',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 11, color: Color(0xFF8A8A8A)),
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