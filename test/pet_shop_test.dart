import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_pet_shop/main.dart';
import 'package:flutter_pet_shop/models/pet.dart';

Future<void> openApp(WidgetTester tester, [List<Pet> pets = const []]) async {
  tester.view.physicalSize = const Size(420, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(PetShopApp(initialPets: pets));
}

Future<void> fill(
    WidgetTester tester, String name, String species, String tutor) async {
  final fields = find.byType(TextFormField);
  await tester.enterText(fields.at(0), name);
  await tester.enterText(fields.at(1), species);
  await tester.enterText(fields.at(2), tutor);
}

void main() {
  testWidgets('cadastra, edita sem duplicar e exclui com atualização imediata',
      (tester) async {
    await openApp(tester);
    expect(find.text('Uma nova amizade começa aqui'), findsOneWidget);
    await tester.tap(find.text('Cadastrar animal'));
    await tester.pumpAndSettle();
    await fill(tester, ' Bidu ', ' Cão ', ' Ana ');
    await tester.tap(find.text('Salvar cadastro'));
    await tester.pumpAndSettle();
    expect(find.text('Bidu'), findsOneWidget);
    expect(find.text('Cão\nTutor: Ana'), findsOneWidget);
    await tester.tap(find.text('Bidu'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(TextFormField, 'Bidu'), findsOneWidget);
    await fill(tester, 'Bidu Júnior', 'Cachorro', 'Ana Maria');
    await tester.tap(find.text('Salvar alterações'));
    await tester.pumpAndSettle();
    expect(find.text('Bidu'), findsNothing);
    expect(find.text('Bidu Júnior'), findsOneWidget);
    expect(find.byType(ListTile), findsOneWidget);
    await tester.tap(find.byTooltip('Excluir Bidu Júnior'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancelar'));
    await tester.pumpAndSettle();
    expect(find.text('Bidu Júnior'), findsOneWidget);
    await tester.tap(find.byTooltip('Excluir Bidu Júnior'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Excluir'));
    await tester.pumpAndSettle();
    expect(find.byType(ListTile), findsNothing);
    expect(find.text('Uma nova amizade começa aqui'), findsOneWidget);
  });

  testWidgets('rejeita campos vazios e espaços; cancelar não cadastra',
      (tester) async {
    await openApp(tester);
    await tester.tap(find.text('Cadastrar animal'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Salvar cadastro'));
    await tester.pumpAndSettle();
    expect(find.text('Informe nome do animal.'), findsOneWidget);
    expect(find.text('Informe espécie.'), findsOneWidget);
    expect(find.text('Informe tutor.'), findsOneWidget);
    await fill(tester, '   ', '   ', '   ');
    await tester.tap(find.text('Salvar cadastro'));
    await tester.pumpAndSettle();
    expect(find.byType(TextFormField), findsNWidgets(3));
    expect(find.text('Informe nome do animal.'), findsOneWidget);
    expect(find.text('Informe espécie.'), findsOneWidget);
    expect(find.text('Informe tutor.'), findsOneWidget);
    await tester.ensureVisible(find.text('Cancelar'));
    await tester.tap(find.text('Cancelar'));
    await tester.pumpAndSettle();
    expect(find.byType(ListTile), findsNothing);
  });

  testWidgets('edita o registro correto quando dois animais têm o mesmo nome',
      (tester) async {
    await openApp(tester, const [
      Pet(name: 'Bidu', species: 'Cão', tutor: 'Ana'),
      Pet(name: 'Bidu', species: 'Gato', tutor: 'Pedro'),
    ]);
    await tester.tap(find.text('Bidu').last);
    await tester.pumpAndSettle();
    await fill(tester, 'Bidu', 'Gato', 'Maria');
    await tester.tap(find.text('Salvar alterações'));
    await tester.pumpAndSettle();
    expect(find.byType(ListTile), findsNWidgets(2));
    expect(find.text('Cão\nTutor: Ana'), findsOneWidget);
    expect(find.text('Gato\nTutor: Maria'), findsOneWidget);
    expect(find.text('Gato\nTutor: Pedro'), findsNothing);
  });
}
