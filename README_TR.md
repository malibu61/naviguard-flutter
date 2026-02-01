# NaviGuard - Denizcilik Rota Planlama ve Risk Analizi

NaviGuard, denizcilik rota planlama ve risk analizi uygulamasıdır. Kullanıcılar harita üzerinde waypoint'ler ekleyerek rotalarını oluşturur, mesafe hesaplamaları yapar, hava durumu ve risk analizi alır.

## Özellikler

- 🗺️ İnteraktif harita üzerinde rota planlama
- 📍 Waypoint ekleme, düzenleme ve silme
- 📏 Otomatik mesafe ve süre hesaplama
- ⚓ Segment bazlı hız ayarları
- ⏰ Saatlik pozisyon hesaplama
- 🌤️ Hava durumu entegrasyonu (API)
- 📡 NAVTEX duyuruları
- 🤖 AI destekli rota analizi
- ⚠️ Risk değerlendirmesi

## Kurulum

### Gereksinimler

- Flutter SDK 3.10.4+
- Dart 3.x
- Visual Studio Code veya Android Studio

### Adımlar

1. Bağımlılıkları yükleyin:
```bash
flutter pub get
```

**NOT:** Eğer kullanıcı adınızda boşluk varsa ve `build_runner` hatası alıyorsanız, `.g.dart` dosyaları zaten manuel olarak oluşturulmuştur. Build runner çalıştırmanıza gerek yoktur.

2. Uygulamayı çalıştırın:
```bash
flutter run
```

## Proje Yapısı

```
lib/
├── main.dart                 # Ana uygulama entry point
├── models/                   # Veri modelleri
│   ├── waypoint.dart
│   ├── segment.dart
│   ├── hourly_position.dart
│   ├── weather_data.dart
│   ├── navtex_announcement.dart
│   └── analysis_result.dart
├── providers/                # State management (Provider)
│   ├── route_provider.dart
│   ├── navtex_provider.dart
│   └── analysis_provider.dart
├── services/                 # İş mantığı ve API servisleri
│   ├── api_service.dart
│   ├── calculation_service.dart
│   └── storage_service.dart
├── screens/                  # Ekranlar
│   ├── home_screen.dart
│   ├── route_planning_screen.dart
│   └── navtex_screen.dart
├── widgets/                  # Özel widget'lar
│   ├── map/
│   │   └── map_view.dart
│   ├── sidebar/
│   │   └── sidebar_panel.dart
│   └── dialogs/
│       ├── analysis_dialog.dart
│       └── waypoint_popup.dart
├── utils/                    # Yardımcı fonksiyonlar
│   ├── constants.dart
│   ├── theme.dart
│   └── extensions.dart
└── config/                   # Yapılandırma
    └── api_config.dart
```

## Kullanım

### Rota Oluşturma

1. Harita üzerinde herhangi bir noktaya tıklayarak waypoint ekleyin
2. İlk waypoint yeşil (başlangıç), son waypoint kırmızı (bitiş) renkte gösterilir
3. Waypoint'lere tıklayarak detayları görün veya silin

### Hız Ayarları

- **Tek Hız Modu:** Tüm segmentler için aynı hız kullanılır
- **Segment Bazlı Hız:** Her segment için ayrı hız ayarlanabilir (gelecek özellik)

### İstatistikler

Sol panelde şu bilgiler görüntülenir:
- Toplam mesafe (Deniz Mili - NM)
- Tahmini süre (saat ve dakika)
- Waypoint sayısı

### Analiz

"Analiz Et" butonuna tıklayarak:
- Hava durumu analizi
- NAVTEX duyurularına göre risk değerlendirmesi
- AI destekli öneriler alabilirsiniz

## API Yapılandırması

API endpoint'lerini `lib/config/api_config.dart` dosyasından yapılandırabilirsiniz:

```dart
class ApiConfig {
  static const String baseUrl = 'https://localhost:7279';
}
```

## Teknolojiler

- **Flutter**: UI framework
- **Provider**: State management
- **flutter_map**: Harita görüntüleme
- **Dio**: HTTP istekleri
- **json_serializable**: JSON serileştirme
- **Google Fonts**: Özel fontlar

## Hesaplamalar

### Mesafe Hesaplama
Haversine formülü kullanılarak iki nokta arası mesafe hesaplanır (Deniz Mili cinsinden).

### Heading Hesaplama
İki nokta arasındaki yön 0-360 derece arasında hesaplanır.

### Saatlik Pozisyonlar
Belirlenen hız ve başlangıç saatine göre, geminin her saat başında nerede olacağı hesaplanır ve haritada turuncu marker'lar ile gösterilir.

## Geliştirme Notları

### Build Runner Sorunu

Eğer kullanıcı adınızda boşluk varsa (örn: "Muhammet Ali"), build_runner komutları hata verebilir. Bu durumda:

1. `.g.dart` dosyaları zaten manuel olarak oluşturulmuştur
2. Model sınıflarında değişiklik yaparsanız, build_runner'ı şu şekilde çalıştırabilirsiniz:

```bash
# Proje dizinini başka bir yere (boşluksuz) kopyalayın
# Veya
flutter pub run build_runner build --delete-conflicting-outputs
```

### Gelecek Özellikler

- [ ] Segment bazlı hız düzenleme UI
- [ ] Rota kaydetme/yükleme
- [ ] Waypoint sürükle-bırak
- [ ] Çoklu rota karşılaştırma
- [ ] Offline harita desteği
- [ ] Export/Import (JSON, GPX)

## Lisans

Bu proje eğitim amaçlı geliştirilmiştir.

## İletişim

Sorularınız için lütfen GitHub Issues kullanın.
