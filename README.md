# MetaLib

MetaLib, çalışmak için yer arayan ve aradığı kitabın hangi kütüphanede olduğunu öğrenmek isteyen okurlar için geliştirilmiş bir Flutter uygulamasıdır. Şubelerin doluluk oranlarını karşılaştırabilir, kitap ya da yazar adıyla katalogda arama yapabilir ve ziyaret geçmişini görebilirsin.

Diyelim ki öğleden sonra **Kürk Mantolu Madonna**’yı okumak istiyorsun. Örnek katalogda Sabahattin Ali’yi aradığında üç romanı üç ayrı şubede görürsün. Aradığın kitap Moda Kütüphanesi’nde. Ana sayfadaki göstergeye göre 120 kişilik şubede 78 kişi var. Böylece yola çıkmadan önce hem kitabın yerini hem de şubenin ne kadar dolu olduğunu görebilirsin.

[![MetaLib’de kütüphane dolulukları, ziyaret geçmişi ve kitap arama](docs/portfolio/cover.webp)](docs/portfolio/cover.webp)

**[Uygulama turu · 36 sn](https://github.com/Vasseurr/MetaLib/raw/refs/heads/main/docs/portfolio/tour.mp4)** · **[Etkileşimli demoyu indir · ZIP](https://github.com/Vasseurr/MetaLib/raw/refs/heads/main/docs/portfolio/demo.zip)**

## Şube seçimi ve kitap arama

| Kısa tur | Kütüphaneler | Yazara göre arama |
| :---: | :---: | :---: |
| <a href="docs/portfolio/preview.gif"><img src="docs/portfolio/preview.gif" alt="Şube seçiminden katalogda kitap aramaya uzanan kısa tur" width="235"></a> | <a href="docs/portfolio/screens/01-Kutuphaneler.webp"><img src="docs/portfolio/screens/01-Kutuphaneler.webp" alt="Altı şubenin doluluk yüzdeleri ve kapasiteleri" width="235"></a> | <a href="docs/portfolio/screens/06-Yazar-Arama.webp"><img src="docs/portfolio/screens/06-Yazar-Arama.webp" alt="Sabahattin Ali’nin üç kitabı ve bulundukları şubeler" width="235"></a> |

| Okurun sorusu | Uygulamada izlenecek yol |
| --- | --- |
| Hangi şube daha sakin? | **Ana Sayfa** üzerindeki yüzdeleri karşılaştır. Şube kartına dokunarak adresi, telefon numarasını ve kapasiteyi incele. |
| Kitap hangi şubede? | **Kitaplar** sekmesinde arama yap. Her sonucun altında şube adı yer alır. Kitaba dokunarak türünü, sayfa sayısını ve özetini görebilirsin. |
| Son ziyaretim ne zamandı? | Oturum açtıktan sonra **Log Bilgileri** sekmesine geç. Her ziyaretin giriş ve varsa çıkış kaydını tarihe ve şubeye göre incele. |

### Kütüphaneye giriş ve çıkış

Hesabına giriş yaptıktan sonra şube ayrıntısındaki **Kütüphaneye katıl** düğmesiyle ziyaretini başlatabilirsin. Aktif ziyaretin varsa aynı şubeyi tekrar açtığında **Kütüphaneden çıkış yap** seçeneği görünür. **Profil** ekranından kullanıcı adını ve iletişim bilgilerini düzenleyebilirsin.

Doluluk yüzdesi, sunucudan gelen kişi sayısının toplam kapasiteye oranıdır. Katalogdaki şube bilgisi kitabın hangi kütüphaneye ait olduğunu gösterir. Uygulama masa ayırtmaz veya kitabın ödünç alınabilirliğini doğrulamaz.

## Demoyu dene

[ZIP dosyasını indir](https://github.com/Vasseurr/MetaLib/raw/refs/heads/main/docs/portfolio/demo.zip), arşivi çıkar ve içindeki `MetaLib.html` dosyasını tarayıcıda aç. İşaretli alanlarla ekranlar arasında geçebilir, ok tuşlarıyla veya kaydırarak ilerleyebilirsin.

- **Şube turu** için sol üstteki Moda Kütüphanesi kartını aç. **Kütüphaneye katıl** düğmesi seni örnek ziyaret geçmişine götürür.
- **Katalog turu** için **Kitaplar** sekmesine geç. Arama alanına dokunarak hazır Sabahattin Ali sonuçlarını aç ve ilk kitaba dokun.

Çevrimdışı demo 11 ekran görüntüsünden oluşur. Arama sonuçları ve formlar önceden hazırlanmıştır. Demo kamera kullanmaz, hesap açmaz ve ziyaret kaydetmez. Şubeler, iletişim bilgileri, doluluk oranları, kitapların şubelere dağılımı ve okur bilgileri kurgusaldır. Kitap kapakları ve sayfa sayıları Türkiye İş Bankası Kültür Yayınları kataloğundan alınmıştır. Kütüphane fotoğrafları Unsplash’tan seçilmiştir.

<details>
<summary><strong>11 ekran görüntüsünü incele</strong></summary>

**Kütüphaneler, ziyaretler ve katalog**

<p><a href="docs/portfolio/screens/01-Kutuphaneler.webp"><img src="docs/portfolio/screens/01-Kutuphaneler.webp" alt="Şubelerin doluluk oranları ve kapasiteleri" width="23%"></a>
<a href="docs/portfolio/screens/02-Kutuphane.webp"><img src="docs/portfolio/screens/02-Kutuphane.webp" alt="Moda Kütüphanesi adresi, telefonu ve ziyaret başlatma düğmesi" width="23%"></a>
<a href="docs/portfolio/screens/03-Ziyaretler.webp"><img src="docs/portfolio/screens/03-Ziyaretler.webp" alt="Kütüphane giriş ve çıkış kayıtları" width="23%"></a>
<a href="docs/portfolio/screens/04-Katalog.webp"><img src="docs/portfolio/screens/04-Katalog.webp" alt="Şube adlarıyla birlikte kitap kataloğu" width="23%"></a></p>

**Kitap ayrıntıları ve yazar araması**

<p><a href="docs/portfolio/screens/05-Martin-Eden.webp"><img src="docs/portfolio/screens/05-Martin-Eden.webp" alt="Jack London’ın Martin Eden romanı ve özeti" width="30%"></a>
<a href="docs/portfolio/screens/06-Yazar-Arama.webp"><img src="docs/portfolio/screens/06-Yazar-Arama.webp" alt="Sabahattin Ali aramasının sonuçları" width="30%"></a>
<a href="docs/portfolio/screens/07-Kurk-Mantolu-Madonna.webp"><img src="docs/portfolio/screens/07-Kurk-Mantolu-Madonna.webp" alt="Kürk Mantolu Madonna’nın künyesi ve özeti" width="30%"></a></p>

**Okur profili ve üyelik**

<p><a href="docs/portfolio/screens/08-Profil.webp"><img src="docs/portfolio/screens/08-Profil.webp" alt="Okur profili ve iletişim bilgileri" width="23%"></a>
<a href="docs/portfolio/screens/09-Profil-Duzenle.webp"><img src="docs/portfolio/screens/09-Profil-Duzenle.webp" alt="Kullanıcı adını düzenleme" width="23%"></a>
<a href="docs/portfolio/screens/10-Giris.webp"><img src="docs/portfolio/screens/10-Giris.webp" alt="Kullanıcı adı ve şifreyle giriş" width="23%"></a>
<a href="docs/portfolio/screens/11-Kayit.webp"><img src="docs/portfolio/screens/11-Kayit.webp" alt="Yeni okur kayıt formu" width="23%"></a></p>

</details>

[Çekim bilgileri ve görsel kaynakları](docs/portfolio/credits.txt) · [İlk tanıtım görselinin yer aldığı README](https://github.com/Vasseurr/MetaLib/blob/d92f1fd717388ebd4c9b67cd7261165dec1cc3b1/README.md)

## Teknik yapı

[Uygulama başlangıcında](lib/main.dart) **Hive** hazırlanır ve **GetX** ana ekranı açar. [Ana sayfa](lib/view/home/ui/home_page.dart) kütüphane ve kitap listelerini ister. Kullanıcı oturum açmışsa ziyaret kayıtlarını da yükler. [Sekme düzeni](lib/view/home/ui/home.dart) dört görünümü bir `IndexedStack` içinde tutar.

### Bir kitap araması nasıl işlenir?

1. [Kitaplar ekranı](lib/view/home/ui/book.dart) büyütece dokunulduğunda arama metnini [HomeController](lib/view/home/controller/home_controller.dart) içindeki `searchBooks` metoduna iletir. Kamera simgesiyle açılan `flutter_barcode_scanner` bileşeni de okuduğu kodları aynı metoda gönderir.
2. [HomeRepository](lib/view/home/repository/home_repository.dart) sorguyu [HomeService](lib/view/home/service/home_service.dart) katmanına aktarır. Servis **Dio** ile `POST /api/search` isteğini gönderir. Arama terimi `item` sorgu parametresine yazılır.
3. [SearchDao](lib/view/home/model/DAO/search_dao.dart) yanıttaki kitapları [Book](lib/view/home/model/DTO/book_dto.dart) nesnelerine dönüştürür. GetX sonuç listesini günceller. Seçilen kitabın bilgileri [ayrıntı ekranında](lib/view/home/ui/book_detail.dart) gösterilir.

### Ziyaret kaydı nasıl eşleştirilir?

[Şube ekranı](lib/view/home/ui/lib_detail.dart) açık bir ziyaret olup olmadığını kontrol eder. Sunucu giriş işlemini onayladığında uygulama ziyaret kimliğini Hive’a kaydeder. Çıkış isteğinde bu kimliği kullanıcı ve şube kimlikleriyle birlikte gönderir. [Ziyaret geçmişi](lib/view/home/ui/log.dart) giriş ve çıkışları ayrı satırlarda gösterir.

## Geliştirici kurulumu

Bu depo Flutter istemcisini içerir. Kütüphane verileri, arama, üyelik ve ziyaret işlemleri için uyumlu bir API gerekir. Sunucu kurmadan ekranları incelemek için çevrimdışı demoyu kullanabilirsin.

<details>
<summary><strong>Android geliştirme ortamını hazırla</strong></summary>

**Flutter 3.7.12 ile uyumluluk**

[Uyarı penceresindeki](lib/core/components/utils/utils.dart) `FlatButton` bileşenini `TextButton` ile değiştir. [Eski tema dosyasında](lib/core/init/theme/panache/red_theme.dart) metin seçimi renklerini `ThemeData.textSelectionTheme` altında bir `TextSelectionThemeData` nesnesine taşı. `textSelectionColor` için `selectionColor`, `textSelectionHandleColor` için `selectionHandleColor` kullan. `cursorColor` adını korur. Paketleri yükledikten sonra `dart analyze lib` ile bu değişiklikleri kontrol edebilirsin.

1. [Paket yapılandırması](pubspec.yaml) Dart sürümünü `>=2.12.0 <3.0.0` ile sınırlar. Çekimlerde Flutter 3.7.12 ve Dart 2.19.6 kullanıldı. [Android projesi](android/app/build.gradle) SDK 30 ile derlenecek şekilde ayarlanmıştır.
2. [AppConstants.API_URL](lib/core/constants/app_constants.dart) değerini kendi test sunucuna yönlendir. [Üyelik servisi](lib/view/auth/service/auth_service.dart) ve [katalog servisi](lib/view/home/service/home_service.dart) aynı temel adresi kullanır. Örnek yanıtları hazırlarken [veri modellerindeki](lib/view/home/model/) alan adlarını esas al.
3. Depo kökünde aşağıdaki komutları çalıştır.

```sh
flutter pub get
flutter run -t lib/main.dart
```

İlk açılışta şube ve kitap listelerinin geldiğini kontrol et. Barkod taramayı denemek için kamera erişimi olan bir cihaz kullan.

</details>
