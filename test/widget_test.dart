import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stajera_flutter/main.dart';

void main() {
  test('demo marketplace has varied profiles, listings, and questions', () {
    expect(demoInternships.length, greaterThanOrEqualTo(10));
    expect(demoMembers.length, greaterThanOrEqualTo(12));
    expect(demoQuestions.length, greaterThanOrEqualTo(8));
  });

  testWidgets('StajEra home screen opens', (tester) async {
    await tester.pumpWidget(const StajEraApp());

    expect(find.text('StajEra'), findsOneWidget);
  });

  testWidgets('a demo application can be withdrawn from applications', (
    tester,
  ) async {
    await tester.pumpWidget(const StajEraApp());
    await tester.tap(find.text('Başvurular'));
    await tester.pumpAndSettle();

    expect(find.text('3 aktif başvuru'), findsOneWidget);
    await tester.tap(find.text('Başvuruyu geri çek').first);
    await tester.pumpAndSettle();

    expect(find.text('Başvuruyu geri çek?'), findsOneWidget);
    await tester.tap(find.text('Geri çek'));
    await tester.pumpAndSettle();

    expect(find.text('2 aktif başvuru'), findsOneWidget);
    expect(find.text('Demo başvurun geri çekildi'), findsOneWidget);
  });

  testWidgets('CV builder creates a preview from profile details', (
    tester,
  ) async {
    await tester.pumpWidget(const StajEraApp());
    await tester.tap(find.text('Profil'));
    await tester.pumpAndSettle();

    await tester.dragUntilVisible(
      find.text('Yapay zekâ ile CV oluştur'),
      find.byType(Scrollable).first,
      const Offset(0, -350),
    );
    await tester.tap(find.text('Yapay zekâ ile CV oluştur'));
    await tester.pumpAndSettle();

    expect(find.text('CV asistanın'), findsOneWidget);
    final targetField = find.byWidgetPredicate(
      (widget) =>
          widget is TextField &&
          widget.decoration?.labelText == 'Hedef pozisyon',
    );
    await tester.enterText(targetField, 'Ürün tasarımı stajyeri');
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pumpAndSettle();
    await tester.dragUntilVisible(
      find.text('CV taslağı oluştur'),
      find.byType(Scrollable).first,
      const Offset(0, -350),
    );
    await tester.tap(find.text('CV taslağı oluştur'));
    await tester.pumpAndSettle();

    expect(find.text('CV önizlemesi'), findsOneWidget);
    expect(
      find.textContaining('Ece Aydın, İstanbul Üniversitesi'),
      findsOneWidget,
    );
  });
}
