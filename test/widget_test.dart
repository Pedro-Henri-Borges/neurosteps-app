import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';
import 'package:neurostaps/app_state.dart';
import 'package:neurostaps/main.dart';
import 'package:neurostaps/conta_local.dart';
import 'package:neurostaps/screens/06_jornada_screen.dart';

void main() {
  testWidgets('Exibe a tela inicial do NeuroSteps', (tester) async {
    await tester.binding.setSurfaceSize(const Size(360, 600));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(MyApp(inicializacao: Future<void>.value()));
    await tester.pumpAndSettle();
    final entrar = find.text('Entrar');
    await tester.ensureVisible(entrar);
    await tester.tap(entrar);
    await tester.pumpAndSettle();
    expect(
      find.text('Crie uma conta para acessar o NeuroSteps neste aparelho.'),
      findsOneWidget,
    );
    await tester.tap(find.text('Criar conta'));

    await tester.pumpAndSettle();
    expect(find.text('E-mail'), findsOneWidget);
    expect(find.text('Senha'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Abre missão da Jornada e impede registro vazio', (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 750));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      const MaterialApp(home: JornadaScreen(nomeResponsavel: 'Pessoa Teste')),
    );
    final primeiraEtapa = find.text('Conhecendo a Criança');
    expect(primeiraEtapa.hitTestable(), findsOneWidget);
    final etapa = find.text('Conquistas');
    expect(
      tester.getTopLeft(primeiraEtapa).dy,
      lessThan(tester.getTopLeft(etapa).dy),
    );
    await tester.ensureVisible(etapa);
    await tester.tap(etapa);
    await tester.pumpAndSettle();
    expect(find.text('Celebre um pequeno avanço'), findsOneWidget);
    await tester.tap(find.text('Registrar descoberta'));
    await tester.pumpAndSettle();

    final salvar = find.text('Salvar descoberta');
    await tester.ensureVisible(salvar);
    await tester.tap(salvar);
    await tester.pump();
    expect(
      find.text('Escreva uma observação ou adicione uma mídia.'),
      findsOneWidget,
    );
    expect(find.text('Sua descoberta foi salva'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  test('Restaura perfil e mídia e apaga descobertas persistidas', () async {
    final pasta = await Directory.systemTemp.createTemp('neurosteps-teste-');
    addTearDown(() => pasta.delete(recursive: true));
    const perfil = {
      'nomeResponsavel': 'Pessoa Teste',
      'nomeCrianca': 'Criança Teste',
      'relacaoResponsavel': 'Responsável',
    };
    final origem = await File('${pasta.path}/anexo.m4a')
        .writeAsString('exemplo');
    final estado = AppState(pastaLocal: () async => pasta);
    await estado.carregar();
    await estado.salvarPerfil(perfil);
    await Future.wait([
      estado.adicionarDescoberta(
        {
          'titulo': 'Observação',
          'categoria': 'Interesses',
          'missao': 'Meu desenho favorito',
        },
        midias: {'audio': XFile(origem.path)},
      ),
      estado.adicionarDescoberta({
        'titulo': 'Outra observação',
        'categoria': 'Rotina',
      }),
    ]);

    const email = 'teste@example.com';
    const senha = 'teste-offline-123';
    final conta = await ContaLocal.criar(email, senha);
    await estado.cadastrarConta(conta, {
      ...perfil,
      'nomeCrianca': 'Outro nome',
    });
    expect(estado.perfil, perfil);
    final dados = await File('${pasta.path}/neurosteps/dados.json')
        .readAsString();
    expect(dados, isNot(contains(senha)));
    await estado.sair();

    final reaberto = AppState(pastaLocal: () async => pasta);
    await reaberto.carregar();
    expect(reaberto.perfil, perfil);
    expect(reaberto.sessaoEncerrada, isTrue);
    expect(reaberto.contagemPorCategoria, {'Interesses': 1, 'Rotina': 1});
    expect(reaberto.missoesComRegistroEtapa1, 1);
    final registro = reaberto.descobertas.last;
    final arquivo = reaberto.arquivoDeMidia(
      registro['midias']['audio'] as String,
    );
    expect(await arquivo.readAsString(), 'exemplo');

    expect(await reaberto.entrar(email, 'senha-errada'), isFalse);
    expect(reaberto.sessaoEncerrada, isTrue);
    expect(await reaberto.entrar(' Teste@Example.com ', senha), isTrue);
    await reaberto.carregar();
    expect(reaberto.sessaoEncerrada, isFalse);
    expect(reaberto.totalDescobertas, 2);

    await reaberto.limparTudo();
    expect(await arquivo.exists(), isFalse);
    await reaberto.carregar();
    expect(reaberto.descobertas, isEmpty);
    expect(reaberto.perfil, perfil);
  });
}
