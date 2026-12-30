import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Runs an offline app tour. Set SHOTS to a local folder to export stills.
/// With RECORD=1, sequence.json lists the frames and hold times at 30 fps.
void tour(
  String name,
  Widget Function() app,
  Future<void> Function(Tour) steps,
) {
  testWidgets('$name • V2', (tester) async {
    tester.view.devicePixelRatio = 3;
    tester.view.physicalSize = const Size(1170, 2532);
    addTearDown(tester.view.reset);
    final t = Tour(tester);
    await tester.runAsync(() async {
      final list = jsonDecode(await rootBundle.loadString('FontManifest.json'));
      for (final f in list) {
        final loader = FontLoader(f['family']);
        for (final face in f['fonts']) {
          loader.addFont(rootBundle.load(face['asset']));
        }
        await loader.load();
      }
    });
    await tester.pumpWidget(MaterialApp(home: SizedBox(key: t.key)));
    await tester.runAsync(() async {
      final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
      for (final asset in manifest.listAssets().where(
        (s) =>
            s.startsWith('assets/photos/') &&
            RegExp(r'\.(jpg|jpeg|webp|png)$').hasMatch(s),
      )) {
        await precacheImage(AssetImage(asset), t.key.currentContext!);
      }
    });
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpWidget(
      RepaintBoundary(
        key: t.key,
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: Column(
            children: [
              _bars(t.barColor, true),
              Expanded(child: app()),
              _bars(t.barColor, false),
            ],
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 700));
    await steps(t);
    expect(
      t.sequence.where((f) => f['still'] == true).length,
      greaterThanOrEqualTo(5),
    );
    if (t.dir != null) {
      File('${t.dir}/sequence.json').writeAsStringSync(jsonEncode(t.sequence));
    }
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 2));
    t.barColor.dispose();
  }, timeout: const Timeout(Duration(minutes: 10)));
}

Widget _bars(ValueNotifier<Color> color, bool top) {
  return ValueListenableBuilder<Color>(
    valueListenable: color,
    builder: (context, bg, _) {
      final fg =
          bg.computeLuminance() < 0.35 ? Colors.white : const Color(0xff13141a);
      return Container(
        height: top ? 44 : 26,
        color: bg,
        alignment: Alignment.center,
        child:
            top
                ? Padding(
                  padding: const EdgeInsets.only(left: 31, right: 23, top: 4),
                  child: Row(
                    children: [
                      Text(
                        '9:41',
                        style: TextStyle(
                          color: fg,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                          letterSpacing: -.4,
                          decoration: TextDecoration.none,
                        ),
                      ),
                      const Spacer(),
                      for (int i = 0; i < 4; i++)
                        Container(
                          margin: EdgeInsets.only(left: 1.4, top: 9 - i * 3.0),
                          width: 3,
                          height: 4 + i * 3.0,
                          decoration: BoxDecoration(
                            color: fg,
                            borderRadius: BorderRadius.circular(.8),
                          ),
                        ),
                      const SizedBox(width: 6),
                      Icon(Icons.wifi_rounded, size: 17, color: fg),
                      const SizedBox(width: 6),
                      Container(
                        width: 23,
                        height: 12,
                        padding: const EdgeInsets.all(1.2),
                        decoration: BoxDecoration(
                          border: Border.all(color: fg.withAlpha(155)),
                          borderRadius: BorderRadius.circular(3.6),
                        ),
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: fg,
                            borderRadius: BorderRadius.circular(1.8),
                          ),
                        ),
                      ),
                      Container(
                        width: 1.8,
                        height: 5,
                        margin: const EdgeInsets.only(left: 1),
                        decoration: BoxDecoration(
                          color: fg.withAlpha(155),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ],
                  ),
                )
                : Container(
                  width: 132,
                  height: 5,
                  margin: const EdgeInsets.only(top: 5),
                  decoration: BoxDecoration(
                    color: fg,
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
      );
    },
  );
}

class Tour {
  Tour(this.tester);
  final WidgetTester tester;
  final key = GlobalKey();
  final dir = Platform.environment['SHOTS'];
  final recording = Platform.environment['RECORD'] == '1';
  final barColor = ValueNotifier(const Color(0xfff6f7fa));
  set bar(Color c) {
    barColor.value = c;
  }

  final sequence = <Map<String, dynamic>>[];
  int index = 0;
  Future<void> _write(String path, int frames, {bool still = false}) async {
    if (dir != null && (still || recording)) {
      final node =
          key.currentContext!.findRenderObject() as RenderRepaintBoundary;
      await tester.runAsync(() async {
        final image = await node.toImage(pixelRatio: still ? 3 : 2);
        final data = await image.toByteData(format: ui.ImageByteFormat.png);
        final file = File('$dir/$path.png');
        file.parent.createSync(recursive: true);
        file.writeAsBytesSync(data!.buffer.asUint8List());
        image.dispose();
      });
    }
    if (still || recording) {
      sequence.add({'file': '$path.png', 'frames': frames, 'still': still});
    }
  }

  Future<void> shot(String name, {int frames = 62}) async {
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 84));
    expect(tester.takeException(), isNull);
    await _write(name, frames, still: true);
  }

  Future<void> pause(int ms) async {
    final count = (ms * .03).round().clamp(1, 999);
    for (int i = 0; i < count; i++) {
      await tester.pump(const Duration(microseconds: 33333));
      if (recording) await _write('motion/${index++}', 1);
    }
  }

  Future<void> tap(Finder target, {int ms = 500}) =>
      tapAt(tester.getCenter(target), ms: ms);
  Future<void> tapAt(Offset p, {int ms = 500}) async {
    final g = await tester.startGesture(p);
    await pause(100);
    await g.up();
    await pause(ms);
  }

  Future<void> drag(Finder target, Offset delta) async {
    final g = await tester.startGesture(tester.getCenter(target));
    for (int i = 0; i < 12; i++) {
      await g.moveBy(delta / 12);
      await pause(33);
    }
    await g.up();
    await pause(600);
  }

  Future<void> type(Finder target, String text) async {
    await tester.showKeyboard(target);
    for (int i = 1; i <= text.length; i++) {
      tester.testTextInput.enterText(text.substring(0, i));
      await pause(66);
    }
    await pause(350);
  }
}
