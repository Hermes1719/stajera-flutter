# StajEra Flutter Projesi

StajEra, staj arama, firma deneyimi ve öğrenci topluluğunu tek mobil prototipte birleştirir. Arayüz Türkçe içerik ve ferah bir açık temayla hazırlanmıştır.

## Uygulama kapsamı

- 10 örnek staj fırsatı. İlanlarda alan, şehir, süre, ücret bilgisi, başvuru koşulları ve süreç adımları gösterilir.
- 18 temsili aday ve eski stajyer profili. Profil kartlarında eğitim, beceriler, deneyim, danışmanlık uygunluğu ve doğrulama örnekleri bulunur.
- 8 topluluk sorusu, firma bazlı filtreler ve 10 anonim deneyim değerlendirmesi.
- Başvurular sekmesinde demo başvuru durumu, sonraki adım ve onay sorusuyla başvuruyu geri çekme akışı.
- Şirket profilleri, ilan detayları, örnek şirket puanları, kaydedilen ilanlar ve firma paneli.
- Yerel şablonla Türkçe CV taslağı hazırlama ve metni kopyalama.

## Android Studio'da açma

Android Studio'da **File > Open** seçip `StajEra-Flutter-Proje` klasörünü açın. Flutter ve Dart eklentileri kurulu olmalı. Bir Android emülatörü veya bağlı telefon seçip Run'a basın.

## Proje dosyaları

- `lib/main.dart` mobil ekranları ve demo akışlarını içerir.
- `test/widget_test.dart` ekran ve başvuru akışı için widget testlerini içerir.
- `pubspec.yaml` Flutter bağımlılıklarını tanımlar.
- PowerPoint sunumu öğrenci numaraları içerdiği için bu depoya eklenmemiştir; teslim klasöründe yer alır.

## Demo ve gizlilik sınırları

Uygulamadaki kişi, şirket, ilan, başvuru ve değerlendirme kayıtlarının tamamı hayalî demo verisidir. Doğrulanmış gibi işaretlenen profiller de doğrulama akışını göstermek için hazırlanmış örneklerdir. Prototip gerçek belge kontrolü veya kimlik doğrulaması yapmaz. Başvuru ve geri çekme durumu yerel örnek akışta tutulur. Sunucu, gerçek hesap, canlı mesajlaşma, ödeme veya başvuru entegrasyonu yoktur.

CV ekranı yerel bir metin şablonuyla taslak hazırlar. Canlı bir yapay zekâ servisine bağlı değildir ve kullanıcı verisini dışarı göndermez. Gerçek AI bağlantısı için güvenli sunucu/API entegrasyonu gerekir.

## APK notu

Teslim klasöründeki `StajEra.apk` önceki kaynak sürümünden üretilmiştir. Bu klasördeki son kod değişikliklerini içermez. Güncel kodu çalıştırmak veya yeni APK üretmek için bu projeyi Android Studio'da açıp Flutter SDK erişimi sağlandıktan sonra Run ya da Build APK komutunu kullanın. APK test imzası taşır ve mağaza dağıtımına hazır değildir.
