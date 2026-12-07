# Mini Catalog App

[English](../README.md) | **Türkçe**

Flutter ile öğrenme amacıyla geliştirilmiş küçük bir ürün kataloğu uygulaması. Ürünleri bir mock API'den çeker. Kullanıcılar ürünlere göz atabilir, ürün detaylarını görebilir, adetli bir sepet yönetebilir, cihazda yerel olarak saklanan hesaplarla kayıt olup giriş yapabilir.

> Bu bir eğitim projesidir. Kullanıcı hesapları cihazda düz metin olarak saklanır, gerçek kullanım için uygun değildir.

## Özellikler

- **Ürün kataloğu**: Ürünler [WANTAPI](https://wantapi.com/products.php) üzerinden çekilir ve iki sütunlu bir ızgarada gösterilir.
- **Ürün detayı**: Resim, ad, kısa slogan, açıklama ve fiyat, ayrıca sepete ekleme butonu.
- **Sepet**: Adet artırma ve azaltma, ürün silme. Toplam tutar anlık güncellenir.
- **Kayıt ve giriş**: Hesaplar `shared_preferences` ile kaydedilir. Her kullanıcı kendi anahtarında JSON olarak tutulur.
- **Oturum**: Giriş yapan kullanıcı hatırlanır. Ana sayfadaki giriş ikonu hesap ikonuna dönüşür.
- **Hesap ekranı**: Profil kartı, menü listesi ve çıkış.
- **Koyu ve sıcak tema**: Bütün ekranlar aynı turuncu-kahve geçişli tasarımı kullanır.

## Kullanılan teknolojiler

| | |
|---|---|
| Framework | Flutter (Dart SDK `^3.14.0`) |
| HTTP | [`http`](https://pub.dev/packages/http) |
| Yerel depolama | [`shared_preferences`](https://pub.dev/packages/shared_preferences) |
| Arayüz | [`material_ui`](https://pub.dev/packages/material_ui) |

## Kurulum

Gereksinim: Dart `3.14` veya üstünü içeren Flutter SDK.

```bash
git clone https://github.com/Ekinkaratas/mini-catalog-app.git
cd mini-catalog-app
flutter pub get
flutter run
```

Paket ekledikten ya da güncelledikten sonra uygulamayı durdurup yeniden başlatın. Hot reload yeni native eklentileri yüklemez.

## Proje yapısı

```
lib/
├── main.dart                     Uygulamanın giriş noktası, HomeScreen'i açar
├── components/                   Tekrar kullanılabilir widget'lar
│   ├── auth_text_field.dart      Giriş ve kayıt ekranlarındaki metin alanı
│   ├── cart_item_tile.dart       Adet kontrollü sepet satırı
│   └── product_card_tile.dart    Ana sayfa ızgarasındaki ürün kartı
├── models/
│   ├── product_model.dart        API yanıtı ve ürün modelleri (fromJson / toJson)
│   └── user_model.dart           Kullanıcı modeli (name, email, password)
├── services/
│   ├── api_services.dart         Ürünleri API'den çeker
│   └── local_stroage_services.dart  Kullanıcıları ve oturumu kaydeder
├── utils/
│   └── show_message.dart         Ortak SnackBar yardımcısı
└── views/
    ├── home_screen.dart          Katalog ızgarası, sepet ve hesap kısayolları
    ├── product_detail_screen.dart
    ├── cart_screen.dart
    ├── login_page.dart
    ├── register_page.dart
    └── account_screen.dart
```

## Veriler nasıl saklanıyor

Kayıtlı her kullanıcı `ls_user-<isim>` anahtarında JSON metni olarak tutulur:

```
ls_user-ekin     →  {"name":"ekin","email":"ekin@example.com","password":"..."}
ls_current_user  →  "ekin"
```

`ls_current_user` sadece giriş yapan kullanıcının adını tutar. Kullanıcının bilgileri her zaman kendi anahtarından okunur, böylece veri tek bir yerde durur.

Sepet bellekte bir `Map<int, int>` (ürün id → adet) olarak tutulur ve ana sayfa, detay ve sepet ekranları arasında paylaşılır. Uygulama kapanınca sıfırlanır.

## Bilinen kısıtlar

- Şifreler cihazda düz metin olarak saklanır.
- Sepet, uygulama yeniden açıldığında korunmaz.
- Ana sayfadaki arama alanı henüz ürünleri filtrelemiyor.
- Ödeme butonu ve hesap menüsündeki maddeler (çıkış hariç) henüz işlevsiz.

## Yol haritası

- [ ] Ürün arama
- [ ] Sepetin `shared_preferences` ile kalıcı hâle getirilmesi
- [ ] Favoriler
- [ ] `TextFormField` ile form doğrulama
- [ ] Giriş bilgileri için güvenli depolama (`flutter_secure_storage`)

## Teşekkür

Ürün verileri eğitim ve test amacıyla [WANTAPI](https://wantapi.com) tarafından sağlanmaktadır. Ürün adları ve markalar sahiplerine aittir.
