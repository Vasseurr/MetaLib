import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:metalib_v2/main.dart';
import 'tour.dart';

void main() {
  tour('MetaLib', () => const MetaLib(), (t) async {
    Finder id(String key) => find.byKey(ValueKey(key));
    t.bar = paper;
    await t.shot('01-Ana-Sayfa');
    await t.tap(id('all'));
    await t.shot('02-Kutuphaneler');
    await t.tap(id('branch0'));
    expect(find.text('42 boş yer'), findsOneWidget);
    await t.shot('03-Moda');
    await t.tap(id('check'));
    await t.shot('04-Giris');
    await t.tap(id('seeVisits'));
    await t.shot('05-Ziyaret');
    await t.tap(id('nav1'));
    await t.shot('06-Katalog');
    await t.type(id('query'), 'Sabahattin Ali');
    await t.tester.testTextInput.receiveAction(TextInputAction.search);
    await t.pause(320);
    expect(find.text('3 kitap'), findsOneWidget);
    await t.shot('07-Sabahattin-Ali');
    await t.tap(id('book3'));
    await t.tap(id('save3'), ms: 340);
    await t.shot('08-Madonna', frames: 76);
    await t.tap(id('back'));
    await t.tap(id('shelf'));
    expect(id('book3'), findsOneWidget);
    await t.shot('09-Okuma-Listesi');
    await t.tap(id('back'));
    await t.tap(id('nav3'));
    await t.shot('10-Profil');
    await t.tap(id('logs'));
    await t.tap(id('leave'));
    expect(find.text('AKTİF ZİYARET'), findsNothing);
    await t.shot('11-Gecmis');
  });
}
