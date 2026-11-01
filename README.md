# Biblioteca

Biblioteca, kitap keşfetme ve kişisel okuma takibini tek bir Flutter uygulamasında birleştiren bir Goodreads yeniden tasarım case çalışmasıdır. Amaç, keşif, kitap bilgisi ve kişisel raf akışlarını sade bir arayüzde sunmaktır. Kitap kataloğu Open Library'den; kullanıcı hesabı ve kişisel raf verileri Firebase'den gelir. Goodreads adı, logosu ve görselleri kullanılmaz.

## Case gereksinimleri

Aşağıdaki MVP gereksinimleri `final_case.pdf` içindeki case kapsamını özetler:

| # | Özellik | Gereksinim |
| --- | --- | --- |
| 1 | Kayıt ve giriş | E-posta/şifre ile kayıt ve giriş, şifre sıfırlama; oturum uygulama yeniden açılınca korunmalı. |
| 2 | Keşfet | Trend kitaplar ve en az üç konu rafı gösterilmeli. |
| 3 | Arama | Başlık ve yazar araması; yazarken debounce ve sonuçlarda sayfalama olmalı. |
| 4 | Kitap detayı | Kapak, yazar, açıklama, konu etiketleri ve ilk yayın yılı gösterilmeli; yazar adına dokununca yazar sayfası açılmalı. |
| 5 | Yazar detayı | Fotoğraf, biyografi ve yazarın eserleri gösterilmeli. |
| 6 | Okuma rafları | “Okumak istiyorum”, “Okuyorum” ve “Okudum” rafları olmalı; raf durumu değiştirilebilmeli. |
| 7 | Okuma ilerlemesi | Sayfa veya yüzde ilerlemesi güncellenmeli; bitiş tarihi otomatik kaydedilmeli. |
| 8 | Puan ve not | 1–5 yıldız ve kişisel not kaydedilmeli; not yalnızca kullanıcıya görünmeli. |
| 9 | Yıllık hedef | Yıllık hedef belirlenmeli ve tamamlanan kitap sayısına göre ilerleme gösterilmeli. |
| 10 | Profil ve hesap | Kullanıcı adı, avatar ve temel istatistikler gösterilmeli; çıkış ve hesap silme sağlanmalı. |

Her ekranda yükleniyor, boş ve hata durumları ele alınmalı; hata durumunda yeniden deneme olanağı sunulmalı. Case ayrıca sosyal akış, barkod tarama, çevrimdışı raflar, Google ile giriş, karanlık mod, çoklu dil, okuma istatistikleri ve paylaşılabilir deep linkleri bonus kapsamı olarak tanımlar. Bunlar MVP gereksinimlerinden ayrı değerlendirilir.

## Mimari

Proje **feature-first** ve **Clean Architecture** yaklaşımıyla düzenlenmiştir. Her özellik kendi `presentation`, `domain` ve `data` katmanlarına ayrılır.

```text
presentation  ->  domain repository interface  <-  data repository implementation
                                                    -> data source -> API / Firebase / local cache
```

- `presentation`: Sayfalar, widget'lar ve Cubit/state ile arayüz davranışı.
- `domain`: İş modelleri ve repository sözleşmeleri. Dış servis ve Flutter ayrıntılarından bağımsız tutulur.
- `data`: API/Firebase/yerel depolama erişimi, DTO'lar, dönüştürme ve repository uygulamaları.
- `app/di/injection_container.dart`: GetIt kayıtları ve bağımlılık bağlantıları.
- `app/router`: GoRouter rotaları, sayfa oluşturma ve oturum/onboarding yönlendirmeleri.

UI doğrudan Dio veya Firestore çağırmaz. Open Library'nin endpoint'e özel JSON biçimleri DTO'larda okunup domain modellerine dönüştürülür. Repository'ler hataları `Failure` türlerine, sonuçları `Result` yapısına çevirir.

Arama 400 ms debounce ile çalışır; 3 karakterden kısa sorgularda istek gönderilmez. Yeni sorguda önceki Dio isteği iptal edilir. Taze önbellek varsa ağ isteği yapılmaz; ağ hatasında mevcut bayat kayıt gösterilebilir. Open Library için API anahtarı gerekmez.

## Kullanılan teknolojiler

| Teknoloji | Kullanım |
| --- | --- |
| Flutter / Dart | Android öncelikli mobil uygulama ve arayüz. |
| `flutter_bloc` | Cubit ve state ile ekran durumu yönetimi. Basit akışlarda Bloc event'leri yerine Cubit kullanılır. |
| `get_it` | Bağımlılıkları tek noktadan kaydetme ve sağlama. |
| `go_router` | Sayfa rotaları, yönlendirme ve route parametreleri. |
| `dio` | Open Library HTTP istekleri, timeout ve iptal edilebilir aramalar. İstek hızı interceptor ile sınırlandırılır. |
| `firebase_auth` | E-posta/şifre kimlik doğrulama ve oturum. |
| `cloud_firestore` | Profil ve kullanıcıya özel kitaplık, puan ve not verileri. |
| `hive_ce` | Open Library cevapları için yerel JSON önbelleği. |
| `shared_preferences` | Onboarding ve okuma hedefi gibi küçük yerel tercihler. |
| `cached_network_image` | Kitap kapakları ve yazar fotoğrafları için görsel önbelleği. |
| `freezed`, `json_serializable` | Immutable state/DTO kodu ve JSON dönüştürme kodu üretimi. |
| `bloc_test`, `mocktail` | Cubit ve repository testleri için araçlar. |
| `image_picker` | Profil fotoğrafı seçimi. |
| `lottie` | Karşılama/onboarding animasyonu. |
| `liquid_glass_easy` | Alt gezinme ve menülerde cam görünümü. |

Case'in önerdiği paketler genel olarak kullanılmıştır. Arama için ayrı Bloc ve transformer yerine Cubit içindeki debounce ve Dio `CancelToken` tercih edilmiştir; bu seçim mevcut arama akışını sade tutar.

## Rakip uygulamalar ve konumlandırma

| Uygulama | Öne çıkan yönü | Biblioteca'nın case içindeki odağı |
| --- | --- | --- |
| [Goodreads](https://www.goodreads.com/about/us) | Kitap rafları, öneriler, puanlar ve geniş okur topluluğu. | Goodreads markasını veya görsellerini kullanmadan keşif ve kişisel rafların temel akışını yeniden tasarlamak. |
| [The StoryGraph](https://app.thestorygraph.com/stats) | Okuma istatistikleri; ruh hali ve okuma temposu gibi kitap nitelikleri. | Bu MVP'de istatistik derinliği yerine katalog keşfi, kitap/yazar detayları ve okuma takibi. |
| [Hardcover](https://hardcover.app/) | Okuma takibi, kitap keşfi ve okur profili odaklı alternatif. | Open Library kataloğu ve Firebase altyapısıyla sınırlı süre içinde çalışan temel okuma takip deneyimi. |

Bu karşılaştırma ürün kapsamı düzeyindedir; özellikler zamanla değişebileceğinden bağlantılar ilgili ürünlerin güncel sayfalarına yönlendirir.

## Çalıştırma

Flutter SDK kurulu ve proje için Firebase yapılandırması hazır olmalıdır. Bağımlılıkları yükleyip Android cihaz veya emülatörde çalıştırın:

```bash
flutter pub get
flutter run
```

Android release APK üretmek için:

```bash
flutter build apk --release
```

Firebase platform ayarları `lib/firebase_options.dart` içindedir. Başka bir Firebase projesi kullanıyorsanız FlutterFire CLI ile yapılandırmayı yenileyin. Open Library anahtarı gerekmez.

## Test ve statik analiz

Tüm testleri çalıştırmak ve statik analiz yapmak için:

```bash
flutter test
flutter analyze
```

Tek bir test dosyasını çalıştırmak için:

```bash
flutter test test/app/features/auth/presentation/cubit/sign_in_cubit_test.dart
```
