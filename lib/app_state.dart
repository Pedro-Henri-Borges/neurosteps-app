import 'package:flutter/material.dart';

/// Estado global simples, compartilhado por todas as telas.
class AppState extends ChangeNotifier {
  AppState._interno();
  static final AppState instancia = AppState._interno();

  static const int totalMissoesEtapa1 = 6;
  static const List<String> _missoesEtapa1 = [
    'Meu desenho favorito',
    'Atividades favoritas',
    'Brincadeiras e descobertas',
    'O que desperta curiosidade',
    'Interesses do cotidiano',
  ];

  final List<Map<String, dynamic>> _descobertas = [];

  List<Map<String, dynamic>> get descobertas =>
      List.unmodifiable(_descobertas.reversed);

  int get totalDescobertas => _descobertas.length;

  Map<String, int> get contagemPorCategoria {
    final Map<String, int> contagem = {};
    for (final d in _descobertas) {
      final categoria = (d['categoria'] as String?) ?? 'Outros';
      contagem[categoria] = (contagem[categoria] ?? 0) + 1;
    }
    return contagem;
  }

  Map<String, dynamic>? get ultimaDescoberta =>
      _descobertas.isEmpty ? null : _descobertas.last;

  int get missoesComRegistroEtapa1 {
    final registradas = _descobertas
        .map((d) => d['missao'] as String?)
        .where((m) => m != null && _missoesEtapa1.contains(m))
        .toSet();
    return registradas.length.clamp(0, totalMissoesEtapa1);
  }

  double get progressoEtapa1 => missoesComRegistroEtapa1 / totalMissoesEtapa1;

  void adicionarDescoberta(Map<String, dynamic> descoberta) {
    _descobertas.add(descoberta);
    notifyListeners();
  }

  void limparTudo() {
    _descobertas.clear();
    notifyListeners();
  }
}