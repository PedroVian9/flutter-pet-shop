// Gera capturas reais da interface com o renderizador do Flutter.
// Execute: flutter test tool/capture_screenshots_test.dart --update-goldens
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_pet_shop/main.dart';

void main() {
  testWidgets('captura as telas para o README', (tester) async {
    final previousShadows = debugDisableShadows;
    debugDisableShadows = false;
    addTearDown(() => debugDisableShadows = previousShadows);
    tester.view.physicalSize = const Size(420, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    // Usa a fonte distribuída com o SDK, evitando a fonte Ahem dos testes.
    final sdkRoot = Platform.environment['FLUTTER_ROOT'];
    if (sdkRoot == null) {
      throw StateError('Execute este arquivo com flutter test.');
    }
    await tester.runAsync(() async {
      final font = File(
        '$sdkRoot/bin/cache/artifacts/material_fonts/roboto-regular.ttf',
      );
      final loader = FontLoader('Roboto')
        ..addFont(Future.value(ByteData.sublistView(await font.readAsBytes())));
      await loader.load();
      final icons = File(
        '$sdkRoot/bin/cache/artifacts/material_fonts/materialicons-regular.otf',
      );
      final iconLoader = FontLoader(
        'MaterialIcons',
      )..addFont(Future.value(ByteData.sublistView(await icons.readAsBytes())));
      await iconLoader.load();
    });

    const captureKey = Key('screenshot');
    await tester.pumpWidget(
      const RepaintBoundary(key: captureKey, child: PetShopApp()),
    );
    await tester.pumpAndSettle();
    Future<void> capture(String name) => expectLater(
      find.byKey(captureKey),
      matchesGoldenFile('../docs/screenshots/$name.png'),
    );

    await capture('01-lista-vazia');
    await tester.tap(find.text('Cadastrar animal'));
    await tester.pumpAndSettle();
    await capture('02-cadastro');
    await tester.tap(find.text('Salvar cadastro'));
    await tester.pumpAndSettle();
    await capture('03-validacao');

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Bidu');
    await tester.enterText(fields.at(1), 'Cão');
    await tester.enterText(fields.at(2), 'Ana');
    await tester.tap(find.text('Salvar cadastro'));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    await capture('04-listagem');
    await tester.tap(find.text('Bidu'));
    await tester.pumpAndSettle();
    await capture('05-edicao');
    await tester.tap(find.text('Cancelar'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Excluir Bidu'));
    await tester.pumpAndSettle();
    await capture('06-exclusao');
  });
}
