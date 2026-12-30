import 'dart:ui' show PointerDeviceKind;
import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/material.dart';
import 'catalog.dart';

const green = Color(0xff0c5344),
    forest = Color(0xff093f35),
    amber = Color(0xffFFBD58),
    paper = Color(0xffFAF9F3),
    ink = Color(0xff162E28),
    muted = Color(0xff65746E),
    line = Color(0xffE3E5DC),
    mint = Color(0xffe4f0e6),
    white = Colors.white;
const edges = EdgeInsets.symmetric(horizontal: 20);
TextStyle heading(double size, [Color color = ink]) => TextStyle(
    fontFamily: 'Literata',
    fontWeight: FontWeight.w600,
    fontSize: size,
    height: 1.21,
    color: color,
    letterSpacing: -size * .038);
TextStyle text(double size,
        [Color color = ink, FontWeight weight = FontWeight.w500]) =>
    TextStyle(
        fontFamily: 'Inter',
        fontWeight: weight,
        fontSize: size,
        height: 1.35,
        color: color,
        letterSpacing: -.18);
TextStyle bold(double size, [Color color = ink]) =>
    text(size, color, FontWeight.w700);
TextStyle tag([Color color = green]) =>
    bold(10, color).copyWith(letterSpacing: 1.3);
Widget gap(double size) => SizedBox(width: size, height: size);
Widget touch(String name, VoidCallback action, Widget child, {String? label}) =>
    Semantics(
        button: true,
        label: label,
        child: MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                key: ValueKey(name),
                onTap: action,
                child: child)));
Widget circle(String key, String label, IconData icon, VoidCallback action,
        {Color bg = white, Color color = green}) =>
    touch(
        key,
        action,
        Container(
            width: 41,
            height: 41,
            alignment: Alignment.center,
            decoration: BoxDecoration(
                color: bg,
                shape: BoxShape.circle,
                border: Border.all(color: line, width: .6)),
            child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 220),
                child:
                    Icon(icon, color: color, size: 21, key: ValueKey(icon)))),
        label: label);
Widget pill(String label, {Color bg = mint, Color color = green}) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
    decoration:
        BoxDecoration(color: bg, borderRadius: BorderRadius.circular(22)),
    child: Text(label, style: text(12, color, FontWeight.w600)));
Widget action(String key, String label, VoidCallback call,
        {IconData icon = CupertinoIcons.arrow_right,
        Color bg = green,
        Color fg = white}) =>
    touch(
        key,
        call,
        Container(
            height: 54,
            decoration: BoxDecoration(
                color: bg, borderRadius: BorderRadius.circular(16)),
            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              Text(label, style: bold(15, fg)),
              gap(12),
              Icon(icon, size: 19, color: fg)
            ])));
Widget photo(int id) => Image.asset('assets/photos/${branches[id].image}.jpg',
    fit: BoxFit.cover, width: double.infinity, height: double.infinity);
Widget cover(int id, double h) => Container(
    height: h,
    width: h * .61,
    decoration:
        BoxDecoration(borderRadius: BorderRadius.circular(4), boxShadow: const [
      BoxShadow(color: Color(0x29291206), blurRadius: 9, offset: Offset(1, 4)),
      BoxShadow(color: Color(0x161C1912), blurRadius: 2)
    ]),
    child: ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: Image.asset('assets/photos/${books[id].cover}.jpg',
            fit: BoxFit.fill)));
void main() => runApp(const MetaLib());

class MetaLib extends StatelessWidget {
  const MetaLib({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'MetaLib',
        debugShowCheckedModeBanner: false,
        scrollBehavior: const MaterialScrollBehavior().copyWith(dragDevices: {
          ...const MaterialScrollBehavior().dragDevices,
          PointerDeviceKind.mouse
        }),
        theme: ThemeData(
            fontFamily: 'Inter',
            scaffoldBackgroundColor: paper,
            colorScheme: ColorScheme.fromSeed(
                seedColor: green, primary: green, surface: paper)),
        builder: (_, child) => ColoredBox(
            color: paper,
            child: Center(
                child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 520),
                    child: child))),
        home: const LibraryApp(),
      );
}

class LibraryApp extends StatefulWidget {
  const LibraryApp({super.key});
  @override
  State<LibraryApp> createState() => _LibraryState();
}

class _LibraryState extends State<LibraryApp> {
  final changed = ValueNotifier(0);
  final query = TextEditingController();
  final visits = [
    Visit(3, 'Dün', 608, 804),
    Visit(0, '3 gün önce', 912, 1076),
    Visit(5, '5 gün önce', 550, 705),
    Visit(2, '1 hafta önce', 700, 872)
  ];
  final favorites = <int>{0, 2};
  final elapsed = Stopwatch()..start();
  // Start at the demo clock's 09.41 and measure time locally.
  int get now => 581 + elapsed.elapsed.inMinutes;
  Visit? get current => visits.first.end == null ? visits.first : null;
  int used(int id) => branches[id].used + (current?.branch == id ? 1 : 0);
  int free(int id) => branches[id].seats - used(id);
  int percent(int id) => (100 * used(id) / branches[id].seats).round();
  int tab = 0;
  bool quietFirst = false;
  String reader = 'Ece Aksoy', handle = 'ece.okur';
  String get initials => reader
      .split(' ')
      .where((part) => part.isNotEmpty)
      .take(2)
      .map((part) => part.characters.first.toUpperCase())
      .join();
  void refresh() {
    changed.value++;
  }

  @override
  void dispose() {
    query.dispose();
    changed.dispose();
    elapsed.stop();
    super.dispose();
  }

  void go(int index) {
    FocusManager.instance.primaryFocus?.unfocus();
    Navigator.of(context).popUntil((route) => route.isFirst);
    tab = index;
    refresh();
  }

  void open(Widget Function() content) {
    FocusManager.instance.primaryFocus?.unfocus();
    Navigator.of(context).push(PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 340),
        reverseTransitionDuration: const Duration(milliseconds: 280),
        pageBuilder: (_, __, ___) => SafeArea(
            child: ValueListenableBuilder<int>(
                valueListenable: changed, builder: (_, __, ___) => content())),
        transitionsBuilder: (_, animation, __, child) => SlideTransition(
            position: Tween(begin: const Offset(1, 0), end: Offset.zero)
                .animate(CurvedAnimation(
                    parent: animation,
                    curve: Curves.easeOutCubic,
                    reverseCurve: Curves.easeInCubic)),
            child: child)));
  }

  Widget back() => circle('back', 'Geri', CupertinoIcons.arrow_left,
      () => Navigator.of(context).pop(),
      color: ink);
  Widget top(String name, {Widget? end}) => Padding(
      padding: edges,
      child: SizedBox(
          height: 70,
          child: Row(children: [
            back(),
            gap(16),
            Expanded(child: Text(name, style: heading(22))),
            if (end != null) end
          ])));
  Widget save(int id) => circle(
          'save$id',
          favorites.contains(id) ? 'Listemden kaldır' : 'Listeme ekle',
          favorites.contains(id)
              ? CupertinoIcons.bookmark_fill
              : CupertinoIcons.bookmark, () {
        favorites.contains(id) ? favorites.remove(id) : favorites.add(id);
        refresh();
      });
  @override
  Widget build(BuildContext context) => SafeArea(
      child: ValueListenableBuilder<int>(
          valueListenable: changed,
          builder: (_, __, ___) => Scaffold(
                bottomNavigationBar: Container(
                    height: 65,
                    decoration: const BoxDecoration(
                        color: paper,
                        border: Border(top: BorderSide(color: line))),
                    child: Row(children: [
                      nav(0, 'Ana sayfa', CupertinoIcons.house,
                          CupertinoIcons.house_fill),
                      nav(1, 'Katalog', CupertinoIcons.book,
                          CupertinoIcons.book_fill),
                      nav(2, 'Ziyaretler', CupertinoIcons.clock,
                          CupertinoIcons.clock_fill),
                      nav(3, 'Profil', CupertinoIcons.person,
                          CupertinoIcons.person_fill),
                    ])),
                body: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 225),
                    child: KeyedSubtree(
                        key: ValueKey(tab),
                        child: switch (tab) {
                          0 => home(),
                          1 => catalog(),
                          2 => history(),
                          _ => profile()
                        })),
              )));
  Widget nav(int n, String name, IconData icon, IconData active) => Expanded(
      child: touch(
          'nav$n',
          () => go(n),
          Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(tab == n ? active : icon,
                size: 23, color: tab == n ? green : muted),
            gap(5),
            Text(name,
                style: text(11.5, tab == n ? green : muted,
                    tab == n ? FontWeight.w700 : FontWeight.w500))
          ])));
  Widget brand({Color color = green}) =>
      Row(mainAxisSize: MainAxisSize.min, children: [
        CustomPaint(size: const Size(37, 34), painter: Emblem(color)),
        gap(8),
        Text('MetaLib',
            style: text(26, color, FontWeight.w800)
                .copyWith(letterSpacing: -1.25)),
      ]);
  Widget section(String title, String label, String key, VoidCallback cb) =>
      Row(children: [
        Expanded(child: Text(title, style: heading(22))),
        touch(
            key,
            cb,
            Padding(
                padding: const EdgeInsets.symmetric(vertical: 9),
                child: Row(children: [
                  Text(label, style: text(13, green, FontWeight.w600)),
                  gap(4),
                  const Icon(CupertinoIcons.chevron_right,
                      size: 14, color: green)
                ])))
      ]);
  Widget home() {
    final id = current?.branch ?? 0;
    return ListView(
        padding: const EdgeInsets.fromLTRB(19, 0, 19, 15),
        children: [
          SizedBox(
              height: 72,
              child: Row(children: [
                brand(),
                const Spacer(),
                circle('shelf', 'Okuma listem', CupertinoIcons.bookmark,
                    () => open(shelf)),
                gap(11),
                touch(
                    'profile',
                    () => go(3),
                    CircleAvatar(
                        radius: 20,
                        backgroundColor: const Color(0xffFCE6BC),
                        child: Text(initials, style: bold(14, forest))))
              ])),
          gap(6),
          section('Kütüphaneler', 'Tümü', 'all', () => open(branchList)),
          gap(10),
          touch(
              'hero',
              () => open(() => branch(id)),
              ClipRRect(
                  borderRadius: BorderRadius.circular(22),
                  child: Column(children: [
                    SizedBox(
                        height: 214,
                        child: Stack(fit: StackFit.expand, children: [
                          photo(id),
                          const DecoratedBox(
                              decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                Color(0x14001910),
                                Color(0x05001819),
                                Color(0xdd001b16)
                              ],
                                      stops: [
                                0,
                                .33,
                                1
                              ]))),
                          Positioned(
                              top: 15,
                              left: 15,
                              child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 11, vertical: 7),
                                  decoration: BoxDecoration(
                                      color: paper,
                                      borderRadius: BorderRadius.circular(30)),
                                  child: Row(children: [
                                    const Icon(CupertinoIcons.location_solid,
                                        size: 14, color: green),
                                    gap(4),
                                    Text('Kadıköy', style: bold(12, forest))
                                  ]))),
                          Positioned(
                              bottom: 17,
                              left: 17,
                              right: 17,
                              child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  alignment: Alignment.centerLeft,
                                  child: Text(branches[id].name,
                                      style: heading(27, white)))),
                        ])),
                    ColoredBox(
                        color: forest,
                        child: Padding(
                            padding: const EdgeInsets.fromLTRB(17, 15, 17, 15),
                            child: Row(children: [
                              ring(id, dark: true),
                              gap(13),
                              Expanded(
                                  child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                    Text(
                                        current == null
                                            ? '${free(id)} boş yer'
                                            : 'Ziyaretin sürüyor',
                                        style: bold(16, white)),
                                    gap(3),
                                    Text(
                                        '${used(id)} / ${branches[id].seats} kişi',
                                        style:
                                            text(12, const Color(0xffCAE0D6))),
                                  ])),
                              Container(
                                  decoration: const BoxDecoration(
                                      shape: BoxShape.circle, color: amber),
                                  padding: const EdgeInsets.all(11),
                                  child: const Icon(
                                      CupertinoIcons.arrow_up_right,
                                      size: 20,
                                      color: forest))
                            ])))
                  ]))),
          gap(17),
          section('Kitap seçkisi', 'Kataloğa git', 'browse', () {
            query.clear();
            go(1);
          }),
          gap(10),
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            for (int i in [0, 1, 2]) Expanded(child: tile(i, 159))
          ]),
        ]);
  }

  Widget ring(int id, {bool dark = false}) => SizedBox.square(
      dimension: dark ? 54 : 49,
      child: Stack(fit: StackFit.expand, children: [
        Padding(
            padding: const EdgeInsets.all(2.5),
            child: CircularProgressIndicator(
                value: used(id) / branches[id].seats,
                strokeWidth: 4.5,
                strokeCap: StrokeCap.round,
                color: dark || percent(id) > 78 ? amber : green,
                backgroundColor: dark ? const Color(0x38FFFFFF) : line)),
        Center(
            child: Text('%${percent(id)}', style: bold(12, dark ? white : ink)))
      ]));
  Widget tile(int i, double h) => touch(
      'tile$i',
      () => open(() => book(i)),
      Column(children: [
        cover(i, h),
        gap(10),
        Text(books[i].title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: bold(12.5)),
        gap(4),
        Text(books[i].author,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: text(11, muted))
      ]));
  Widget branchList() {
    final order = List.generate(branches.length, (i) => i);
    if (quietFirst) order.sort((a, b) => percent(a).compareTo(percent(b)));
    return Scaffold(
        body: ListView(padding: EdgeInsets.zero, children: [
      top('Kütüphaneler'),
      gap(12),
      Padding(
          padding: edges,
          child: Row(children: [
            Expanded(
                child: Text('Kadıköy   ·   6 şube', style: text(13, muted))),
            touch('sort', () {
              quietFirst = !quietFirst;
              refresh();
            },
                Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 11, vertical: 9),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(22),
                        color: quietFirst ? green : mint),
                    child: Row(children: [
                      Icon(Icons.sort_rounded,
                          size: 18, color: quietFirst ? white : green),
                      gap(6),
                      Text('Önce en sakin',
                          style: bold(12, quietFirst ? white : green))
                    ])))
          ])),
      gap(10),
      for (final i in order) Padding(padding: edges, child: branchRow(i))
    ]));
  }

  Widget branchRow(int id, {bool arrow = false}) => touch(
      'branch$id',
      () => open(() => branch(id)),
      Container(
          padding: const EdgeInsets.symmetric(vertical: 15),
          decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: line))),
          child: Row(children: [
            ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: SizedBox(width: 75, height: 70, child: photo(id))),
            gap(13),
            Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  Text(branches[id].name, style: bold(15)),
                  gap(5),
                  Text(
                      current?.branch == id
                          ? 'Ziyaretin sürüyor'
                          : '${free(id)} boş yer  ·  ${branches[id].seats} kişi',
                      style: text(12.5, muted)),
                ])),
            gap(5),
            arrow
                ? const Icon(CupertinoIcons.chevron_right,
                    size: 18, color: green)
                : ring(id)
          ])));
  Widget info(IconData icon, String label, String value) => Padding(
      padding: const EdgeInsets.only(bottom: 17),
      child: Row(children: [
        CircleAvatar(
            radius: 20,
            backgroundColor: mint,
            child: Icon(icon, color: green, size: 20)),
        gap(13),
        Expanded(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: text(12, muted)),
          gap(3),
          Text(value, style: text(14, ink, FontWeight.w600))
        ]))
      ]));
  Widget branch(int id) {
    final b = branches[id];
    final here = current?.branch == id;
    return Scaffold(
        bottomNavigationBar: Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 14),
            child: action(
                'check',
                here
                    ? 'Çıkış yap'
                    : current != null
                        ? 'Aktif ziyaretimi gör'
                        : 'Giriş yap',
                here
                    ? leave
                    : current != null
                        ? () => go(2)
                        : () => enter(id),
                icon: here ? Icons.logout_rounded : Icons.login_rounded)),
        body: ListView(padding: EdgeInsets.zero, children: [
          SizedBox(
              height: 274,
              child: Stack(fit: StackFit.expand, children: [
                photo(id),
                Positioned(top: 15, left: 17, child: back())
              ])),
          Padding(
              padding: edges,
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    gap(21),
                    Text('KADIKÖY   /   İSTANBUL', style: tag()),
                    gap(6),
                    Text(b.name, style: heading(26)),
                    gap(19),
                    Container(
                        padding: const EdgeInsets.all(17),
                        decoration: BoxDecoration(
                            color: forest,
                            borderRadius: BorderRadius.circular(17)),
                        child: Column(children: [
                          Row(children: [
                            Text('${free(id)} boş yer', style: bold(18, white)),
                            const Spacer(),
                            Text('%${percent(id)} dolu', style: bold(14, amber))
                          ]),
                          gap(13),
                          Row(children: [
                            for (int j = 0; j < 32; j++)
                              Expanded(
                                  child: Container(
                                      margin: const EdgeInsets.symmetric(
                                          horizontal: 1.3),
                                      height: 18,
                                      decoration: BoxDecoration(
                                          color: j < 32 * used(id) / b.seats
                                              ? amber
                                              : const Color(0xff467267),
                                          borderRadius:
                                              BorderRadius.circular(2))))
                          ]),
                          gap(11),
                          Row(children: [
                            Text('${used(id)} kişi içeride',
                                style: text(12, white)),
                            const Spacer(),
                            Text('Kapasite  ${b.seats}', style: text(12, white))
                          ])
                        ])),
                    gap(22),
                    info(CupertinoIcons.location_solid, 'Adres', b.address),
                    info(CupertinoIcons.clock, 'Çalışma saatleri', b.hours),
                    info(CupertinoIcons.wifi, 'Olanaklar',
                        'Wi-Fi, priz ve sessiz çalışma alanı')
                  ]))
        ]));
  }

  void enter(int id) {
    if (current != null) return;
    final record = Visit(id, 'Bugün', now);
    visits.insert(0, record);
    refresh();
    showModalBottomSheet<void>(
        context: context,
        backgroundColor: paper,
        useSafeArea: true,
        isScrollControlled: true,
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
        builder: (modal) => SafeArea(
            child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(22, 12, 22, 22),
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  Container(
                      width: 43,
                      height: 5,
                      decoration: BoxDecoration(
                          color: line, borderRadius: BorderRadius.circular(6))),
                  gap(20),
                  const CircleAvatar(
                      radius: 33,
                      backgroundColor: mint,
                      child: Icon(CupertinoIcons.checkmark_seal_fill,
                          size: 41, color: green)),
                  gap(15),
                  Text('İyi okumalar, ${reader.split(" ").first}!',
                      style: heading(25)),
                  gap(7),
                  Text('Kütüphaneye girişin kaydedildi.',
                      style: text(14, muted)),
                  gap(20),
                  activeCard(record, checkout: false),
                  gap(19),
                  action('seeVisits', 'Ziyaretlerime git', () => go(2)),
                  gap(9),
                  TextButton(
                      onPressed: () => Navigator.pop(modal),
                      child: Text('Şubeye dön', style: bold(14, green)))
                ]))));
  }

  void leave() {
    final record = current;
    if (record == null) return;
    record.end = now;
    go(2);
  }

  Widget activeCard(Visit v, {bool checkout = true}) => ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Stack(children: [
        const Positioned.fill(
            child: ColoredBox(
                color: forest, child: CustomPaint(painter: Ripples()))),
        Padding(
            padding: const EdgeInsets.all(19),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                const Icon(Icons.circle, size: 9, color: amber),
                gap(8),
                Text('AKTİF ZİYARET', style: tag(amber))
              ]),
              gap(12),
              Text(branches[v.branch].name, style: heading(21, white)),
              gap(7),
              Text('Giriş saati  ·  ${clock(v.start)}', style: text(13, white)),
              if (checkout) ...[
                gap(20),
                action('leave', 'Çıkış yap', leave,
                    icon: Icons.logout_rounded, bg: amber, fg: forest)
              ],
            ]))
      ]));
  String get totalTime {
    final minutes =
        visits.fold<int>(0, (sum, v) => sum + (v.end ?? now) - v.start);
    return '${minutes ~/ 60} sa ${minutes % 60} dk';
  }

  Widget history() =>
      ListView(padding: const EdgeInsets.fromLTRB(20, 20, 20, 14), children: [
        Text('Ziyaretlerim', style: heading(29)),
        gap(21),
        if (current != null)
          activeCard(current!)
        else
          Container(
              decoration: BoxDecoration(
                  color: forest, borderRadius: BorderRadius.circular(18)),
              clipBehavior: Clip.antiAlias,
              child: CustomPaint(
                  painter: const Ripples(),
                  child: Padding(
                      padding: const EdgeInsets.all(22),
                      child: Row(children: [
                        Expanded(child: metric('${visits.length}', 'Ziyaret')),
                        Expanded(
                            child: metric(
                                '${visits.map((v) => v.branch).toSet().length}',
                                'Şube')),
                        Expanded(
                            flex: 2, child: metric(totalTime, 'Toplam süre')),
                      ])))),
        gap(23),
        Text('Geçmiş ziyaretler', style: heading(20)),
        gap(5),
        for (int i = 0; i < visits.length; i++)
          if (visits[i].end != null) visitRow(i)
      ]);
  Widget metric(String value, String label) => Column(children: [
        FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(value, style: heading(22, white))),
        gap(5),
        Text(label, style: text(12, amber))
      ]);
  Widget visitRow(int i) {
    final v = visits[i];
    return touch(
        'visit$i',
        () => open(() => branch(v.branch)),
        Container(
            padding: const EdgeInsets.symmetric(vertical: 14),
            decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: line))),
            child: Row(children: [
              ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child:
                      SizedBox(width: 63, height: 66, child: photo(v.branch))),
              gap(13),
              Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                    Text(v.day, style: text(11.5, muted)),
                    gap(3),
                    Text(branches[v.branch].name, style: bold(14)),
                    gap(4),
                    Text(
                        v.start == v.end
                            ? '${clock(v.start)}  ·  1 dakikadan kısa'
                            : '${clock(v.start)}  –  ${clock(v.end!)}',
                        style: text(12, green))
                  ])),
              const Icon(CupertinoIcons.chevron_right, size: 17, color: muted)
            ])));
  }

  Widget catalog() {
    final q = fold(query.text.trim());
    final filtered = [
      for (int i in [3, 1, 2, 4, 0, 5])
        if (fold('${books[i].author} ${books[i].title}').contains(q)) i
    ];
    return ListView(
        padding: const EdgeInsets.fromLTRB(20, 17, 20, 20),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        children: [
          Row(children: [
            Expanded(child: Text('Kitap kataloğu', style: heading(27))),
            circle('shelf', 'Okuma listem', CupertinoIcons.bookmark,
                () => open(shelf))
          ]),
          gap(20),
          TextField(
              key: const ValueKey('query'),
              controller: query,
              onChanged: (_) => refresh(),
              style: text(15),
              cursorColor: green,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                  hintText: 'Kitap veya yazar ara',
                  hintStyle: text(14, muted),
                  prefixIcon:
                      const Icon(CupertinoIcons.search, size: 21, color: green),
                  suffixIcon: query.text.isEmpty
                      ? null
                      : IconButton(
                          onPressed: () {
                            query.clear();
                            refresh();
                          },
                          icon: const Icon(CupertinoIcons.clear_circled_solid,
                              color: muted, size: 18)),
                  filled: true,
                  fillColor: const Color(0xffECEFE7),
                  border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(15)))),
          gap(23),
          Row(children: [
            Text(q.isEmpty ? 'Tüm kitaplar' : 'Arama sonuçları',
                style: heading(19)),
            const Spacer(),
            Text('${filtered.length} kitap', style: text(13, muted))
          ]),
          gap(7),
          if (q.isEmpty) ...[
            gap(10),
            LayoutBuilder(
                builder: (_, bounds) => Wrap(runSpacing: 22, children: [
                      for (int i in [0, 1, 2, 4, 3, 5])
                        SizedBox(
                            width: bounds.maxWidth / 3, child: tile(i, 158))
                    ]))
          ] else if (filtered.isEmpty)
            Padding(
                padding: const EdgeInsets.symmetric(vertical: 60),
                child: Column(children: [
                  const Icon(CupertinoIcons.book, size: 48, color: green),
                  gap(15),
                  Text('Bu aramayla eşleşen kitap yok.', style: text(15)),
                  TextButton(
                      onPressed: () {
                        query.clear();
                        refresh();
                      },
                      child: const Text('Tüm kitapları göster'))
                ]))
          else
            for (final i in filtered) bookRow(i)
        ]);
  }

  Widget bookRow(int i) {
    final b = books[i];
    return touch(
        'book$i',
        () => open(() => book(i)),
        Container(
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: line))),
            child: Row(children: [
              cover(i, 115),
              gap(16),
              Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                    Text(b.title, style: heading(16.5)),
                    gap(6),
                    Text(b.author, style: text(13, muted)),
                    gap(11),
                    Row(children: [
                      const Icon(CupertinoIcons.location_solid,
                          color: green, size: 13),
                      gap(5),
                      Flexible(
                          child: Text(branches[b.branch].name,
                              style: text(11.5, green, FontWeight.w600)))
                    ])
                  ])),
              save(i)
            ])));
  }

  Widget shelf() => Scaffold(
          body: ListView(padding: EdgeInsets.zero, children: [
        top('Okuma listem'),
        if (favorites.isNotEmpty) ...[
          Padding(
              padding: edges,
              child: Container(
                  decoration: BoxDecoration(
                      color: forest, borderRadius: BorderRadius.circular(18)),
                  clipBehavior: Clip.antiAlias,
                  child: CustomPaint(
                      painter: const Ripples(),
                      child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 18),
                          child: Row(children: [
                            Expanded(
                                child: metric('${favorites.length}', 'Kitap')),
                            Expanded(
                                child: metric(
                                    '${favorites.fold<int>(0, (sum, i) => sum + books[i].pages)}',
                                    'Sayfa')),
                            Expanded(
                                child: metric(
                                    '${favorites.map((i) => books[i].branch).toSet().length}',
                                    'Şube')),
                          ]))))),
          gap(8)
        ],
        if (favorites.isEmpty) ...[
          gap(55),
          Center(child: Text('Henüz kitap eklemedin.', style: text(15, muted))),
          gap(16),
          Padding(
              padding: edges,
              child: action('emptyList', 'Kataloğa git', () {
                query.clear();
                go(1);
              }))
        ],
        for (final i in favorites) Padding(padding: edges, child: bookRow(i)),
      ]));
  Widget book(int i) {
    final b = books[i];
    return Scaffold(
        body: ListView(padding: EdgeInsets.zero, children: [
      Container(
          height: 300,
          color: const Color(0xffF1E4CD),
          child: CustomPaint(
              painter: const Ripples(light: true),
              child: Stack(children: [
                Positioned(top: 16, left: 18, child: back()),
                Positioned(top: 16, right: 18, child: save(i)),
                Center(child: cover(i, 244))
              ]))),
      Padding(
          padding: edges,
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            gap(21),
            Center(
                child: Text(b.title,
                    style: heading(25), textAlign: TextAlign.center)),
            gap(8),
            Center(
                child: Text(b.author, style: text(15, green, FontWeight.w600))),
            gap(14),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              pill(i == 4 ? 'Öykü' : 'Roman'),
              gap(8),
              pill('${b.pages} sayfa')
            ]),
            gap(20),
            Text('Kitap hakkında', style: heading(18)),
            gap(9),
            Text(b.synopsis,
                style: text(14.5, const Color(0xff465751), FontWeight.w400)
                    .copyWith(height: 1.55)),
            gap(19),
            Text('Bulunduğu şube', style: heading(18)),
            branchRow(b.branch, arrow: true),
            gap(17)
          ]))
    ]));
  }

  Widget profile() =>
      ListView(padding: const EdgeInsets.fromLTRB(20, 18, 20, 22), children: [
        Row(children: [
          Expanded(child: Text('Profilim', style: heading(29))),
          circle('edit', 'Profili düzenle', CupertinoIcons.pencil, edit)
        ]),
        gap(22),
        Container(
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
                color: forest, borderRadius: BorderRadius.circular(22)),
            child: CustomPaint(
                painter: const Ripples(),
                child: Padding(
                    padding: const EdgeInsets.all(21),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(children: [
                            brand(color: white),
                            const Spacer(),
                            Text('OKUR KARTI', style: tag(amber))
                          ]),
                          gap(27),
                          Row(children: [
                            CircleAvatar(
                                radius: 28,
                                backgroundColor: amber,
                                child: Text(initials, style: bold(19, forest))),
                            gap(13),
                            Expanded(
                                child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                  Text(reader,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: heading(21, white)),
                                  gap(4),
                                  Text('@$handle',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: text(14, white))
                                ]))
                          ]),
                          gap(24),
                          Text('ML    0042    0118    0073',
                              style: tag(white)
                                  .copyWith(fontSize: 13, letterSpacing: 2))
                        ])))),
        gap(24),
        Text('Kütüphanem', style: heading(20)),
        gap(7),
        shortcut('list', CupertinoIcons.bookmark, 'Okuma listem',
            '${favorites.length} kitap', () => open(shelf)),
        shortcut('logs', CupertinoIcons.clock, 'Ziyaretlerim',
            '${visits.length} ziyaret', () => go(2)),
        shortcut('all', CupertinoIcons.building_2_fill, 'Kütüphaneler',
            '6 şube', () => open(branchList)),
        shortcut('account', CupertinoIcons.person, 'Profili düzenle', '', edit),
        gap(30),
        Center(
            child: Text('Değişiklikler yalnızca bu oturumda saklanır.',
                style: text(12, muted)))
      ]);
  Widget shortcut(String key, IconData icon, String title, String note,
          VoidCallback call) =>
      touch(
          key,
          call,
          Container(
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: const BoxDecoration(
                  border: Border(bottom: BorderSide(color: line))),
              child: Row(children: [
                Icon(icon, size: 21, color: green),
                gap(13),
                Expanded(child: Text(title, style: bold(14))),
                Text(note, style: text(12, muted)),
                gap(10),
                const Icon(CupertinoIcons.chevron_right, size: 16, color: muted)
              ])));
  void edit() {
    final form = GlobalKey<FormState>();
    showModalBottomSheet<void>(
        isScrollControlled: true,
        backgroundColor: paper,
        context: context,
        builder: (modal) => SafeArea(
            child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(
                    22, 23, 22, 22 + MediaQuery.viewInsetsOf(modal).bottom),
                child: Form(
                    key: form,
                    child: Column(mainAxisSize: MainAxisSize.min, children: [
                      Row(children: [
                        Expanded(
                            child: Text('Profili düzenle', style: heading(22))),
                        circle('close', 'Kapat', CupertinoIcons.xmark,
                            () => Navigator.pop(modal))
                      ]),
                      gap(19),
                      for (int i = 0; i < 2; i++)
                        TextFormField(
                            key: ValueKey('field$i'),
                            initialValue: i == 0 ? reader : handle,
                            maxLength: i == 0 ? 26 : 18,
                            validator: (value) =>
                                value == null || value.trim().isEmpty
                                    ? 'Bu alanı doldur'
                                    : i == 1 && value.contains(' ')
                                        ? 'Boşluk kullanma'
                                        : null,
                            onSaved: (value) {
                              if (i == 0) {
                                reader = value!.trim();
                              } else {
                                handle = value!.trim();
                              }
                            },
                            decoration: InputDecoration(
                                border: const OutlineInputBorder(),
                                labelText:
                                    i == 0 ? 'Ad soyad' : 'Kullanıcı adı')),
                      gap(10),
                      action('done', 'Kaydet', () {
                        if (form.currentState!.validate()) {
                          form.currentState!.save();
                          refresh();
                          Navigator.pop(modal);
                        }
                      }, icon: CupertinoIcons.check_mark)
                    ])))));
  }
}

class Emblem extends CustomPainter {
  const Emblem(this.color);
  final Color color;
  @override
  void paint(Canvas c, Size s) {
    final paint = Paint()..color = color;
    c.drawPath(
        Path()
          ..moveTo(0, 7)
          ..quadraticBezierTo(9, 5, 17, 13)
          ..lineTo(17, 33)
          ..quadraticBezierTo(10, 26, 0, 27)
          ..close(),
        paint);
    c.drawPath(
        Path()
          ..moveTo(37, 7)
          ..quadraticBezierTo(28, 5, 20, 13)
          ..lineTo(20, 33)
          ..quadraticBezierTo(27, 26, 37, 27)
          ..close(),
        paint);
    paint.color = amber;
    c.drawCircle(const Offset(18.5, 5), 4.8, paint);
  }

  @override
  bool shouldRepaint(Emblem oldDelegate) => color != oldDelegate.color;
}

class Ripples extends CustomPainter {
  const Ripples({this.light = false});
  final bool light;
  @override
  void paint(Canvas c, Size s) {
    c.clipRect(Offset.zero & s);
    final p = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = light ? const Color(0x42A26D32) : const Color(0x43FFCC77);
    for (int i = 0; i < 21; i++) {
      c.drawCircle(Offset(s.width * 1.13, s.height * 1.08), 75 + 8.0 * i, p);
      if (light)
        c.drawCircle(Offset(-s.width * .2, s.height * .12), 90 + 8.5 * i, p);
    }
  }

  @override
  bool shouldRepaint(Ripples oldDelegate) => light != oldDelegate.light;
}
