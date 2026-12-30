import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:metalib_v2/main.dart';

Finder key(String id) => find.byKey(ValueKey(id));

Future<void> launch(WidgetTester tester) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = const Size(390, 774);
  addTearDown(tester.view.reset);
  await tester.pumpWidget(const MetaLib());
  await tester.pumpAndSettle();
}

Future<void> tap(WidgetTester tester, String id) async {
  await tester.tap(key(id));
  await tester.pumpAndSettle();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    final manifest =
        jsonDecode(await rootBundle.loadString('FontManifest.json'));
    for (final family in manifest) {
      final loader = FontLoader(family['family']);
      for (final face in family['fonts']) {
        loader.addFont(rootBundle.load(face['asset']));
      }
      await loader.load();
    }
  });

  testWidgets('Sakin şube seçimi, giriş ve çıkışta kapasite değişimi',
      (tester) async {
    await launch(tester);
    await tap(tester, 'all');
    await tap(tester, 'sort');
    expect(tester.getTopLeft(key('branch5')).dy,
        lessThan(tester.getTopLeft(key('branch0')).dy));
    await tap(tester, 'branch5');
    expect(find.text('82 boş yer'), findsOneWidget);
    await tap(tester, 'check');
    await tester.tap(find.text('Şubeye dön'));
    await tester.pumpAndSettle();
    expect(find.text('81 boş yer'), findsOneWidget);
    expect(find.text('19 kişi içeride'), findsOneWidget);
    await tap(tester, 'check');
    expect(find.text('AKTİF ZİYARET'), findsNothing);
    await tap(tester, 'visit0');
    expect(find.text('82 boş yer'), findsOneWidget);
    expect(find.text('Giriş yap'), findsOneWidget);
  });

  testWidgets('Boş aramadan Türkçe başlığa ve okuma listesinden çıkarmaya',
      (tester) async {
    await launch(tester);
    await tap(tester, 'nav1');
    await tester.enterText(key('query'), 'olmayan eser');
    await tester.pumpAndSettle();
    expect(find.text('Bu aramayla eşleşen kitap yok.'), findsOneWidget);
    await tester.tap(find.text('Tüm kitapları göster'));
    await tester.pumpAndSettle();
    expect(find.text('6 kitap'), findsOneWidget);
    await tester.enterText(key('query'), 'KURK MANTOLU');
    await tester.pumpAndSettle();
    expect(find.text('1 kitap'), findsOneWidget);
    expect(find.text('Kürk Mantolu Madonna'), findsOneWidget);
    await tap(tester, 'save3');
    await tap(tester, 'shelf');
    expect(key('book3'), findsOneWidget);
    for (final i in [3, 2, 0]) {
      await tap(tester, 'save$i');
    }
    expect(find.text('Henüz kitap eklemedin.'), findsOneWidget);
    await tap(tester, 'emptyList');
    expect(find.text('6 kitap'), findsOneWidget);
    expect(key('tile3'), findsOneWidget);
  });
}
