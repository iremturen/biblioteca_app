# Biblioteca

Biblioteca, okuma raflarını ve keşfi tek akışta toplayan bir Flutter uygulamasıdır. Kitap verisi [Open Library](https://openlibrary.org) API’sinden gelir. Hesap, profil ve raflar Firebase Authentication ile Cloud Firestore’da durur.

Goodreads adı, logosu veya görselleri kullanılmaz.

## Kapsam

- E-posta ve şifre ile kayıt, giriş, şifre sıfırlama. Oturum uygulama kapanınca korunur.
- Keşfet: trend, günlük, aylık ve yıllık listeler, popüler yazarlar ve konu rafları.
- Başlık veya yazar araması. Yazma durunca istek atılır, liste sayfa sayfa uzar.
- Kitap detayı ve yazar detayı. Yazar adına dokununca yazar sayfası açılır.
- Üç raf: okumak istiyorum, okuyorum, okudum. Raftaki kitap için sayfa ilerlemesi, bitiş tarihi, 1–5 yıldız ve kişisel not.
- Yıllık okuma hedefi.
- Profil: kullanıcı adı, fotoğraf, çıkış ve hesap silme.

## Mimari

Kod feature-first düzenlenir. Her özellik `presentation`, `domain` ve `data` katmanlarına ayrılır.

Ekranlar Cubit kullanır ve repository arayüzünü çağırır. Dio ve Firestore yalnızca data katmanındadır. Open Library cevapları endpoint’e özel DTO’lara alınır, sonra domain entity’sine çevrilir. Ağ hataları `Failure` olur; repository `Result` döner.

Arama 400 ms bekler, 3 karakterden kısa sorguda istek atmaz. `lang=tr` Türkçe baskıyı öne alır, sonuçları elemez. Yeni sorgu gelince önceki Dio isteği iptal edilir. Taze önbellek varsa ağa çıkılmaz. Ağ hata verirse eldeki bayat kayıt gösterilir.

## Paket seçimleri

Case’deki önerilen yığın kullanıldı. Sapmaların gerekçesi aşağıda.

| Paket | Neden |
| --- | --- |
| `flutter_bloc` | Ekran durumu Cubit ile tutulur. Akışlar istek ve sonuç olduğu için ayrı Bloc event sınıfı açılmadı. Arama debounce’u Cubit içindeki zamanlayıcı ve Dio `CancelToken` ile yapılır. |
| `get_it` | Repository, data source ve Cubit kayıtları `lib/app/di/injection_container.dart` içinde tek yerde. |
| `dio` | Open Library istekleri. Ortak `User-Agent`, timeout ve istekler arası 350 ms bekleme interceptor’da. |
| `go_router` | Giriş kapısı, sekme kabuğu ve kitap ile yazar rotaları tek ağaçta. Detay ekranına arama özeti `extra` ile gider. |
| `cached_network_image` | Kapak ve yazar fotoğrafları diskte tutulur. |
| `hive_ce` | Open Library JSON cevapları süreyle saklanır. Raf verisi burada değil, Firestore’da. |
| `shared_preferences` | Onboarding bayrağı ve yıllık hedef gibi küçük yerel değerler. |
| `firebase_auth`, `cloud_firestore` | Spark planında hesap, profil ve kullanıcıya özel raf kayıtları. |
| `freezed`, `json_serializable` | Ekran durumu ve DTO’lar üretilir. Open Library’nin endpoint’e göre değişen alan adları converter ile okunur. |
| `bloc_test`, `mocktail` | Cubit ve repository testleri. |
| `image_picker` | Profil fotoğrafı seçmek için. |
| `lottie` | Karşılama animasyonu. |
| `liquid_glass_easy` | Alt gezinme çubuğunun cam yüzeyi. |

## Çalıştırma

```bash
flutter pub get
flutter run
```

Firebase yapılandırması `lib/firebase_options.dart` içindedir. Open Library anahtar istemez.

Test:

```bash
flutter test
```
