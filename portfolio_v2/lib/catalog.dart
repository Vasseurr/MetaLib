class Branch {
  final String name, area, image, address, hours;
  final int used, seats;
  const Branch(this.name, this.area, this.image, this.address, this.hours,
      this.used, this.seats);
}

const branches = [
  Branch('Moda Kütüphanesi', 'Moda', '1524995997946-a1c2e315a42f',
      'Caferağa Mah. Kitap Sok. No. 8', '09.00 – 22.00', 78, 120),
  Branch('Yeldeğirmeni Kitaplığı', 'Yeldeğirmeni', '1481627834876-b7833e8f5570',
      'Rasimpaşa Mah. Çınar Sok. No. 5', '08.30 – 20.00', 24, 80),
  Branch('Koşuyolu Kitaplığı', 'Koşuyolu', '1568667256549-094345857637',
      'Koşuyolu Mah. Defne Sok. No. 16', '09.00 – 21.00', 144, 160),
  Branch('Kalamış Kitaplığı', 'Kalamış', '1521587760476-6c12a4b040da',
      'Fenerbahçe Mah. Yelken Sok. No. 4', '09.00 – 19.00', 48, 100),
  Branch('Caddebostan Kitaplığı', 'Caddebostan', '1507842217343-583bb7270b66',
      'Caddebostan Mah. Ihlamur Sok. No. 12', '08.00 – 20.00', 108, 150),
  Branch('Göztepe Kütüphanesi', 'Göztepe', '1535905557558-afc4877a26fc',
      'Göztepe Mah. Yaprak Sok. No. 3', '09.00 – 22.00', 18, 100),
];

class Book {
  final String title, author, cover, synopsis;
  final int pages, branch;
  const Book(this.title, this.author, this.cover, this.pages, this.branch,
      this.synopsis);
}

const books = [
  Book('Martin Eden', 'Jack London', 'martin-eden', 528, 0,
      'Genç denizci Martin, bir akşam tanıştığı Ruth’un dünyasına girmek için kitaplara sarılır. Gündüzleri çalışır, geceleri yazar. Birbiri ardına geri dönen yazılarının tek bir okura ulaşacağı günü bekler.'),
  Book('İçimizdeki Şeytan', 'Sabahattin Ali', 'icimizdeki-seytan', 272, 3,
      'Ömer’in vapurda karşılaştığı Macide, İstanbul’da müzik eğitimi alan genç bir kadındır. Aralarındaki yakınlık büyürken Ömer’in arkadaş çevresi ve kendi kararlarıyla yüzleşmekten kaçınması ilişkilerini sınar.'),
  Book('Kuyucaklı Yusuf', 'Sabahattin Ali', 'kuyucakli-yusuf', 232, 5,
      'Küçük yaşta ailesini kaybeden Yusuf, kaymakam Selahattin Bey’in evinde büyür. Edremit’te Muazzez’le kurduğu bağ, kasabanın güçlü aileleriyle yolları kesiştiğinde yeni bir anlam kazanır.'),
  Book('Kürk Mantolu Madonna', 'Sabahattin Ali', 'kurk-mantolu-madonna', 176, 0,
      'Bir Ankara bürosunun sessiz çevirmeni Raif Efendi’nin siyah kaplı defteri, okuru yıllar öncesinin Berlin’ine götürür. Bir sergide karşısına çıkan portre onu ressam Maria Puder’le tanıştırır.'),
  Book('Beyaz Geceler', 'Fyodor Dostoyevski', 'beyaz-geceler', 208, 2,
      'Petersburg sokaklarında geceleri tek başına yürüyen bir hayalperest, kanal kıyısında Nastenka ile karşılaşır. Dört gece boyunca ikisi de bugüne dek kimseye anlatamadığı hayallerini paylaşır.'),
  Book('Suç ve Ceza', 'Fyodor Dostoyevski', 'suc-ve-ceza', 704, 1,
      'Petersburg’da parasızlık yüzünden öğrenimine ara veren Raskolnikov, zihninde kurduğu bir düşünceyi sınamaya karar verir. İşlediği suçun ardından yaşadığı korku, onu kendi vicdanıyla karşı karşıya getirir.'),
];
String fold(String input) => input
    .toLowerCase()
    .replaceAll('i\u0307', 'i')
    .replaceAll('ı', 'i')
    .replaceAll('ş', 's')
    .replaceAll('ç', 'c')
    .replaceAll('ü', 'u')
    .replaceAll('ö', 'o')
    .replaceAll('ğ', 'g');
String clock(int minutes) =>
    '${(minutes ~/ 60 % 24).toString().padLeft(2, '0')}.${(minutes % 60).toString().padLeft(2, '0')}';

class Visit {
  final int branch, start;
  final String day;
  int? end;
  Visit(this.branch, this.day, this.start, [this.end]);
}
