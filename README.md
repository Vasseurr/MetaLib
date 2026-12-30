# MetaLib · V2

MetaLib, kütüphaneye gitmeden önce boş yerleri kontrol etmeyi ve aradığın kitabın hangi şubede bulunduğunu görmeyi sağlayan bir Flutter uygulaması. V2’de şube ziyareti ve kişisel okuma listesi aynı profilde buluşuyor.

[![MetaLib V2 mobil uygulama ekranları](media/v2/cover.webp)](media/v2/tour.mp4)

**[Tam turu izle · 32 sn](media/v2/tour.mp4)** · **[MP4’ü indir](https://github.com/Vasseurr/MetaLib/raw/refs/heads/codex/metalib-v2/media/v2/tour.mp4)** · [Tüm ekranlar](media/v2/screens/) · [Dikey kapak](media/v2/portrait.webp) · [Önceki tasarım](https://github.com/Vasseurr/MetaLib/tree/main#readme)

## Boş bir masa ve okunacak bir kitap

Ece, Kadıköy’deki altı şubeden **Moda Kütüphanesi**’ni açıyor. 120 kişilik salonda 42 boş yer var. Saatlere ve olanaklara baktıktan sonra giriş yapıyor. Aktif ziyaret kartı, şubeyi ve giriş saatini gösteriyor.

Katalogda **Sabahattin Ali** araması üç kitap getiriyor. Ece, o an bulunduğu şubede **Kürk Mantolu Madonna**’yı görüp listesine ekliyor. Kitap sayısı üçe, toplam sayfa sayısı 936’ya çıkıyor. Çıkış yaptığında ziyaret profilindeki geçmişe taşınıyor.

| Kısa tur | Moda Kütüphanesi | Kürk Mantolu Madonna |
| :---: | :---: | :---: |
| <a href="media/v2/tour.mp4"><img alt="MetaLib V2 turunu izle" src="media/v2/preview.gif" width="230"></a> | <a href="media/v2/screens/03-Moda.webp"><img alt="MetaLib · Moda Kütüphanesi" src="media/v2/screens/03-Moda.webp" width="230"></a> | <a href="media/v2/screens/08-Madonna.webp"><img alt="MetaLib · Kürk Mantolu Madonna" src="media/v2/screens/08-Madonna.webp" width="230"></a> |

### Kısa videolar

| Bölüm | Turda göreceklerin |
| --- | --- |
| [Şube ve giriş](media/v2/clip-01.mp4) | Şube karşılaştırma, kapasite, çalışma saatleri ve aktif ziyaret. |
| [Katalogda arama](media/v2/clip-02.mp4) | Yazara göre arama, kitap ayrıntısı ve bulunduğu şube. |
| [Liste ve geçmiş](media/v2/clip-03.mp4) | Güncellenen okuma listesi, üyelik kartı ve ziyaretin sona ermesi. |

<details>
<summary><strong>11 ekran görüntüsünü incele</strong></summary>

**Ana sayfa · Kütüphaneler · Moda Kütüphanesi · Giriş onayı**

<p><a href="media/v2/screens/01-Ana-Sayfa.webp"><img alt="MetaLib · Ana sayfa" src="media/v2/screens/01-Ana-Sayfa.webp" width="23%"></a>
<a href="media/v2/screens/02-Kutuphaneler.webp"><img alt="MetaLib · Kütüphaneler" src="media/v2/screens/02-Kutuphaneler.webp" width="23%"></a>
<a href="media/v2/screens/03-Moda.webp"><img alt="MetaLib · Moda Kütüphanesi" src="media/v2/screens/03-Moda.webp" width="23%"></a>
<a href="media/v2/screens/04-Giris.webp"><img alt="MetaLib · Giriş onayı" src="media/v2/screens/04-Giris.webp" width="23%"></a></p>

**Aktif ziyaret · Kitap kataloğu · Sabahattin Ali · Kürk Mantolu Madonna**

<p><a href="media/v2/screens/05-Ziyaret.webp"><img alt="MetaLib · Aktif ziyaret" src="media/v2/screens/05-Ziyaret.webp" width="23%"></a>
<a href="media/v2/screens/06-Katalog.webp"><img alt="MetaLib · Kitap kataloğu" src="media/v2/screens/06-Katalog.webp" width="23%"></a>
<a href="media/v2/screens/07-Sabahattin-Ali.webp"><img alt="MetaLib · Sabahattin Ali" src="media/v2/screens/07-Sabahattin-Ali.webp" width="23%"></a>
<a href="media/v2/screens/08-Madonna.webp"><img alt="MetaLib · Kürk Mantolu Madonna" src="media/v2/screens/08-Madonna.webp" width="23%"></a></p>

**Okuma listesi · Profil · Ziyaret geçmişi**

<p><a href="media/v2/screens/09-Okuma-Listesi.webp"><img alt="MetaLib · Okuma listesi" src="media/v2/screens/09-Okuma-Listesi.webp" width="31%"></a>
<a href="media/v2/screens/10-Profil.webp"><img alt="MetaLib · Profil" src="media/v2/screens/10-Profil.webp" width="31%"></a>
<a href="media/v2/screens/11-Gecmis.webp"><img alt="MetaLib · Ziyaret geçmişi" src="media/v2/screens/11-Gecmis.webp" width="31%"></a></p>

</details>

## Demoyu dene

[V2 dalını ZIP olarak indir](https://github.com/Vasseurr/MetaLib/archive/refs/heads/codex/metalib-v2.zip), arşivi çıkar ve [Galeri.html](media/v2/Galeri.html) dosyasını tarayıcıda aç. Galeri çevrimdışı çalışır. Görselleri büyütmek için birine dokun, ok tuşlarıyla veya kaydırarak ilerle. Galerinin çalışması için [medya klasöründeki](media/v2/) dosyaları bir arada tut.

**Örnek veriler** · Altı şube ve altı eserle çalışan bu demoda şube bilgileri, kapasite ve ziyaretler temsilîdir. Gerçek bir kütüphanede giriş, rezervasyon veya ödünç alma işlemi yapılmaz. Kitap kapaklarının ve fotoğrafların kaynakları aşağıda yer alır.

### Etkileşimli Flutter sürümü

Bu dalda yeni tasarım [portfolio_v2](portfolio_v2/) klasöründe bağımsız bir Flutter uygulaması olarak çalışır. Ana uygulamanın giriş noktası ve servis ayarları korunur. V2’yi çalıştırmak için bu dalı seçip depo kökünden aşağıdaki komutları kullan.

```sh
cd portfolio_v2
flutter pub get
flutter run -d chrome
```

Flutter 3.29.3 ile test edildi. Videodaki görünümü denemek için tarayıcıyı telefon genişliğine getir. Ekranları [uygulama kodunda](portfolio_v2/lib/main.dart) inceleyebilirsin. Şubeler doluluğa göre sıralanabilir. Bir şubeye giriş yapınca boş yer sayısı bir azalır, çıkışta tekrar artar. Listeye kitap eklemek veya listeden çıkarmak toplam sayfa ve şube sayısını günceller.

<details>
<summary><strong>Tur testi ve kayıt yöntemi</strong></summary>

[Flutter testi](portfolio_v2/test/tour_test.dart) arayüzdeki düğmelere dokunarak aynı senaryoyu tekrarlar. Diğer testler alternatif akışları kontrol eder. Aşağıdaki komutları `portfolio_v2` dizininde çalıştır.

```sh
flutter test
dart analyze lib test
flutter build web --no-web-resources-cdn
```

Görüntüler Flutter’ın telefon boyutundaki test yüzeyinden alındı. Durum çubuğu ve alt gezinme çizgisi sunum için eklendi. Ekran görüntüleri 1170 × 2532 piksel. Tam tur 1080 × 2338 piksel, saniyede 30 kare ve sessizdir. [Kayıt yardımcısı](portfolio_v2/test/tour.dart) ile kareleri yeniden üretmek için testte `SHOTS` ortam değişkenine bir çıktı dizini ver ve `RECORD=1` ayarla.

</details>

[Çekim bilgileri ve görsel kaynakları](media/v2/credits.txt) · [Yatay kapak](media/v2/cover.webp) · [Orijinal uygulamanın teknik rehberi](https://github.com/Vasseurr/MetaLib/blob/main/README.md)
