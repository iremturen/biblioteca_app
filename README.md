# Biblioteca

Biblioteca, kitap keşfetme ve kişisel okuma takibini tek bir Flutter uygulamasında birleştiren bir Goodreads yeniden tasarım case çalışmasıdır. Amaç, keşif, kitap bilgisi ve kişisel raf akışlarını sade bir arayüzde sunmaktır. Kitap kataloğu Open Library'den; kullanıcı hesabı ve kişisel raf verileri Firebase'den gelir. Goodreads adı, logosu ve görselleri kullanılmaz.

## Proje gereksinimleri

| # | Özellik | Gereksinim |
| --- | --- | --- |
| 1 | Kayıt ve giriş | E-posta/şifre ile kayıt ve giriş, şifre sıfırlama; uygulama yeniden açılınca oturum korunmalı. |
| 2 | Keşfet | Trend kitaplar ve en az üç konu bazlı kitap rafı gösterilmeli. |
| 3 | Arama | Başlık ve yazar araması; yazarken debounce ve sonuçlarda sayfalama olmalı. |
| 4 | Kitap detayı | Kapak, yazar, açıklama, konu etiketleri ve ilk yayın yılı gösterilmeli; yazara dokununca yazar sayfası açılmalı. |
| 5 | Yazar detayı | Fotoğraf, biyografi ve yazarın eserleri gösterilmeli. |
| 6 | Okuma rafları | “Okumak istiyorum”, “Okuyorum” ve “Okudum” rafları olmalı; kitap rafı değiştirilebilmeli. |
| 7 | Okuma ilerlemesi | Sayfa veya yüzde ilerlemesi güncellenmeli; bitiş tarihi otomatik kaydedilmeli. |
| 8 | Puan ve not | 1–5 yıldız ve kişisel not kaydedilmeli; not yalnızca kullanıcıya görünmeli. |
| 9 | Yıllık hedef | Hedef belirlenmeli ve tamamlanan kitap sayısına göre ilerleme gösterilmeli. |
| 10 | Profil ve hesap | Kullanıcı adı, avatar ve temel istatistikler; çıkış ve hesap silme olmalı. |


## Mimari

Proje **feature-first** ve **Clean Architecture** yaklaşımıyla düzenlenmiştir. Her özellik kendi `presentation`, `domain` ve `data` katmanlarına ayrılır.

```text
lib/
├── main.dart
├── firebase_options.dart
├── app/
│   ├── app.dart
│   ├── di/                         # GetIt kayıtları
│   ├── router/                     # GoRouter yapılandırması
│   ├── theme/                      # Uygulama teması
│   ├── common/                     # Feature'lar arası ortak Biblioteca kodu
│   │   ├── constants/
│   │   ├── cubit/
│   │   ├── domain/
│   │   ├── services/
│   │   ├── utils/
│   │   └── widgets/
│   └── features/
│       ├── auth/
│       │   ├── data/
│       │   │   ├── datasources/
│       │   │   └── repositories/
│       │   ├── domain/
│       │   │   ├── models/
│       │   │   └── repositories/
│       │   └── presentation/
│       │       ├── cubit/
│       │       ├── pages/
│       │       └── widgets/
│       ├── author_detail/          # Aynı katmanlı feature yapısı
│       ├── book_detail/
│       ├── explore/
│       ├── home/
│       ├── library/
│       ├── main/
│       ├── onboarding/
│       ├── profile/
│       ├── review/
│       └── settings/
└── core/                           # Uygulama genelinde teknik ortaklar
    ├── constants/
    ├── errors/
    ├── models/
    ├── services/
    ├── utils/
    └── widgets/
```

Katmanlar arası istek akışı:

```text
Presentation -> Domain repository interface <- Data repository implementation
                                                  -> Data source -> API / Firebase / local cache
```

- `presentation`: Sayfalar, widget'lar ve Cubit/state ile arayüz davranışı.
- `domain`: İş modelleri ve repository sözleşmeleri. Dış servis ve Flutter ayrıntılarından bağımsız tutulur.
- `data`: API/Firebase/yerel depolama erişimi, DTO'lar, dönüştürme ve repository uygulamaları.
- `app/di/injection_container.dart`: GetIt kayıtları ve bağımlılık bağlantıları.
- `app/router`: GoRouter rotaları, sayfa oluşturma ve oturum/onboarding yönlendirmeleri.

UI doğrudan Dio veya Firestore çağırmaz. Open Library'nin endpoint'e özel JSON biçimleri DTO'larda okunup domain modellerine dönüştürülür. Repository'ler hataları `Failure` türlerine, sonuçları `Result` yapısına çevirir.

Arama 400 ms debounce ile çalışır; 3 karakterden kısa sorgularda istek gönderilmez. Yeni sorguda önceki Dio isteği iptal edilir. Taze önbellek varsa ağ isteği yapılmaz; ağ hatasında mevcut bayat kayıt gösterilebilir. Open Library için API anahtarı gerekmez.

## Kullanılan teknolojiler

### Uygulama çalışma zamanı

| Teknoloji | Projede kullanıldığı yer |
| --- | --- |
| Flutter / Dart | Uygulamanın Android ve iOS arayüzü ve iş kodu. |
| `flutter_bloc` | Sayfa ve widget durumlarını Cubit/State ile yönetir. |
| `get_it` | Servis, repository ve Cubit bağımlılıklarını kaydeder ve sağlar. |
| `go_router` | Sayfa rotaları, yönlendirme ve route parametrelerini yönetir. |
| `dio` | Open Library HTTP istekleri; timeout, iptal ve istek hızı kontrolü. |
| `firebase_core` | Firebase’i uygulama açılışında başlatır. |
| `firebase_auth` | E-posta/şifre ile kayıt, giriş, doğrulama ve oturum işlemleri. |
| `cloud_firestore` | Profil ve kullanıcıya özel kitaplık, puan ve not verileri. |
| `hive_ce`, `hive_ce_flutter` | Open Library JSON cevaplarını cihazda önbelleğe alır ve Hive’ı Flutter’da başlatır. |
| `shared_preferences` | Onboarding durumu ve okuma hedefi tercihlerini yerelde saklar. |
| `cached_network_image` | Kitap kapakları ve yazar fotoğraflarını yükler ve önbelleğe alır. |
| `freezed_annotation` | Cubit state ve DTO tanımlarındaki Freezed anotasyonları. |
| `lottie` | Onboarding animasyonunu gösterir. |
| `image_picker` | Profil fotoğrafı seçer. |
| `liquid_glass_easy` | Alt gezinme çubuğu ve menülerin cam efektini sağlar. |
| `cupertino_icons` | Arayüzde kullanılan Cupertino ikonlarını sağlar. |

### Kod üretimi ve test araçları

| Araç | Kullanım |
| --- | --- |
| `freezed`, `json_serializable`, `json_annotation` | State/DTO ve JSON serileştirme kodunu üretmek için. |
| `build_runner` | Freezed ve JSON kod üreticilerini çalıştırmak için. |
| `flutter_launcher_icons` | `pubspec.yaml` yapılandırmasından Android/iOS uygulama ikonlarını üretmek için. |
| `flutter_lints` | `analysis_options.yaml` içindeki Dart lint kuralları. |
| `flutter_test` | Widget ve birim testlerini çalıştırmak için. |
| `bloc_test` | Cubit state geçişlerini test etmek için. |
| `mocktail` | Repository ve servis bağımlılıklarını testlerde taklit etmek için. |

Arama için ayrı Bloc event'leri yerine Cubit kullanılır; debounce ve Dio `CancelToken` ile yeni sorguda önceki istek iptal edilir.

## Rakip uygulamalar ve konumlandırma

| Uygulama | Öne çıkan yönü | Biblioteca'nın case içindeki odağı |
| --- | --- | --- |
| [Goodreads](https://www.goodreads.com/about/us) | Kitap rafları, öneriler, puanlar ve okur topluluğu. | Markasını veya görsellerini kullanmadan keşif ve kişisel rafların temel akışını yeniden tasarlamak. |
| [The StoryGraph](https://app.thestorygraph.com/stats) | Okuma istatistikleri; ruh hali ve okuma temposu gibi kitap nitelikleri. | Bu MVP'de istatistik derinliği yerine katalog keşfi, kitap/yazar detayları ve okuma takibi. |
| [Hardcover](https://hardcover.app/) | Okuma takibi ve kitap keşfine odaklı alternatif. | Open Library kataloğu ve Firebase altyapısıyla temel okuma takibi sunmak. |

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

## Geliştirme akışı

Değişiklikler için ayrı bir Git branch'i açılır. İş tamamlandığında inceleme ve birleştirme için pull request (PR) oluşturulur.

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
