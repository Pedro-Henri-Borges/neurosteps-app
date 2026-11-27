import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

import 'conta_local.dart';

/// Estado global simples, compartilhado por todas as telas.
class AppState extends ChangeNotifier {
  AppState({Future<Directory> Function()? pastaLocal})
    : _pastaLocal = pastaLocal ?? getApplicationSupportDirectory;

  static final AppState instancia = AppState();
  final Future<Directory> Function() _pastaLocal;
  late Directory _pasta;
  Map<String, String>? _perfil;
  ContaLocal? _conta;
  bool get temConta => _conta != null;
  bool _sessaoEncerrada = false;
  bool get sessaoEncerrada => _sessaoEncerrada;
  Map<String, String>? get perfil => _perfil;

  Future<void> carregar() async {
    final base = await _pastaLocal();
    _pasta = await Directory('${base.path}/neurosteps').create(recursive: true);
    final arquivo = File('${_pasta.path}/dados.json');
    if (!await arquivo.exists()) return;
    final dados = jsonDecode(await arquivo.readAsString()) as Map;
    _sessaoEncerrada = dados['sessaoEncerrada'] == true;
    final conta = dados['conta'] as Map<String, dynamic>?;
    _conta = conta == null ? null : ContaLocal.fromJson(conta);
    _perfil = (dados['perfil'] as Map?)?.cast<String, String>();
    _descobertas
      ..clear()
      ..addAll((dados['descobertas'] as List).cast<Map<String, dynamic>>());
    notifyListeners();
  }

  Future<void> _persistir(
    List<Map<String, dynamic>> registros,
    Map<String, String>? perfil, {
    bool? sessaoEncerrada,
    ContaLocal? conta,
  }) async {
    final temporario = File('${_pasta.path}/dados.tmp');
    await temporario.writeAsString(
      jsonEncode({
        'perfil': perfil,
        'descobertas': registros,
        'conta': (conta ?? _conta)?.toJson(),
        'sessaoEncerrada': sessaoEncerrada ?? _sessaoEncerrada,
      }),
      flush: true,
    );
    await temporario.rename('${_pasta.path}/dados.json');
  }

  Future<void> salvarPerfil(Map<String, String> perfil) =>
      _enfileirar(() async {
        await _persistir(_descobertas, perfil);
        _perfil = Map.unmodifiable(perfil);
        notifyListeners();
      });

  Future<void> cadastrarConta(ContaLocal conta, Map<String, String> perfil) =>
      _enfileirar(() async {
        if (_conta != null) throw StateError('Uma conta local já existe.');
        await _persistir(
          _descobertas,
          _perfil ?? perfil,
          conta: conta,
          sessaoEncerrada: false,
        );
        _perfil ??= Map.unmodifiable(perfil);
        _conta = conta;
        _sessaoEncerrada = false;
        notifyListeners();
      });

  Future<bool> entrar(String email, String senha) async {
    final conta = _conta;
    if (conta == null || !await conta.autenticar(email, senha)) return false;
    await _definirSessaoEncerrada(false);
    return true;
  }

  Future<void> sair() => _definirSessaoEncerrada(true);

  Future<void> _definirSessaoEncerrada(bool encerrada) => _enfileirar(() async {
    await _persistir(_descobertas, _perfil, sessaoEncerrada: encerrada);
    _sessaoEncerrada = encerrada;
    notifyListeners();
  });

  Future<void> _ultimaEscrita = Future<void>.value();

  Future<void> _enfileirar(Future<void> Function() acao) {
    final escrita = _ultimaEscrita.then((_) => acao());
    _ultimaEscrita = escrita.then<void>(
      (_) {},
      onError: (Object _, StackTrace __) {},
    );
    return escrita;
  }

  File arquivoDeMidia(String caminho) => File('${_pasta.path}/$caminho');

  static final int totalMissoesEtapa1 = _missoesEtapa1.length;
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

  Future<void> adicionarDescoberta(
    Map<String, dynamic> descoberta, {
    Map<String, XFile> midias = const {},
  }) => _enfileirar(() async {
    Directory? pastaAnexos;
    final anexos = <String, String>{};
    try {
      if (midias.isNotEmpty) {
        pastaAnexos = await _pasta.createTemp('midia-');
        final nomePasta = pastaAnexos.path.split(Platform.pathSeparator).last;
        for (final item in midias.entries) {
          final extensao =
              RegExp(r'\.[a-zA-Z0-9]{1,8}$')
                  .firstMatch(item.value.name)
                  ?.group(0) ??
              '';
          final nome = '${item.key}$extensao';
          await item.value.saveTo('${pastaAnexos.path}/$nome');
          anexos[item.key] = '$nomePasta/$nome';
        }
      }
      final registro = {...descoberta, 'midias': anexos};
      await _persistir([..._descobertas, registro], _perfil);
      _descobertas.add(registro);
      notifyListeners();
    } catch (_) {
      if (pastaAnexos != null) await pastaAnexos.delete(recursive: true);
      rethrow;
    }
  });

  Future<void> limparTudo() => _enfileirar(() async {
    await _persistir([], _perfil);
    _descobertas.clear();
    notifyListeners();
    await for (final item in _pasta.list()) {
      if (item is Directory &&
          item.path.split(Platform.pathSeparator).last.startsWith('midia-')) {
        await item.delete(recursive: true);
      }
    }
  });
}
