import 'package:local_auth/local_auth.dart';

final _autenticacao = LocalAuthentication();

Future<bool> confirmarIdentidade() => _autenticacao.authenticate(
      localizedReason: 'Confirme sua identidade para acessar o NeuroSteps.',
    );
