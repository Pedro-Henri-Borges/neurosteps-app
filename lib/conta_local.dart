import 'dart:convert';
import 'dart:math';

import 'package:cryptography/cryptography.dart';
import 'package:flutter/foundation.dart';

class ContaLocal {
  const ContaLocal._(this.email, this._sal, this._hash);

  factory ContaLocal.fromJson(Map<String, dynamic> json) => ContaLocal._(
    json['email'] as String,
    json['sal'] as String,
    json['hash'] as String,
  );

  final String email;
  final String _sal;
  final String _hash;

  static String normalizarEmail(String email) => email.trim().toLowerCase();

  static Future<ContaLocal> criar(String email, String senha) async {
    final aleatorio = Random.secure();
    final sal = List.generate(16, (_) => aleatorio.nextInt(256));
    final hash = await compute(_derivar, (senha, sal));
    return ContaLocal._(
      normalizarEmail(email),
      base64Encode(sal),
      base64Encode(hash),
    );
  }

  Future<bool> autenticar(String emailDigitado, String senha) async {
    if (normalizarEmail(emailDigitado) != email) return false;
    final esperado = base64Decode(_hash);
    final calculado = await compute(_derivar, (senha, base64Decode(_sal)));
    return Hash(esperado) == Hash(calculado);
  }

  Map<String, String> toJson() => {'email': email, 'sal': _sal, 'hash': _hash};
}

Future<List<int>> _derivar((String, List<int>) dados) async {
  final pbkdf2 = Pbkdf2.hmacSha256(iterations: 600000, bits: 256);
  final chave = await pbkdf2.deriveKeyFromPassword(
    password: dados.$1,
    nonce: dados.$2,
  );
  return chave.extractBytes();
}
