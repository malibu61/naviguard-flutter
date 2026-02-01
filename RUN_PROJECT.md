# 🚀 NaviGuard Projesini Çalıştırma Kılavuzu

## Hızlı Başlangıç (3 Adım)

### 1️⃣ Terminal Aç
```bash
cd "c:\Users\Muhammet Ali\Desktop\flutter\NaviGuard-flutter\naviguard"
```

### 2️⃣ Paketleri Kontrol Et (İsteğe bağlı)
```bash
flutter pub get
```

### 3️⃣ Çalıştır
```bash
flutter run
```

**veya platform seçerek:**

```bash
# Windows Desktop
flutter run -d windows

# Web (Chrome)
flutter run -d chrome

# Android Emulator
flutter run -d emulator-5554

# Release mode (daha hızlı)
flutter run --release -d windows
```

---

## ✅ Ön Koşullar

### Flutter SDK
```bash
flutter --version
# Flutter 3.10.4+ gereklidir
```

### Backend API
Backend'in çalışıyor olması gerekiyor:
```
https://localhost:7279
```

**Endpoint'ler:**
- POST /api/AiAssistant/analyze-route
- POST /api/weather/coordinates/combined
- POST /api/waterzone/detect
- GET /api/Navtex

---

## 🎮 İlk Kullanım

### 1. Rota Oluştur
```
1. Haritaya 3-4 kere tıkla (waypoint ekle)
2. Sağ panelde mesafe ve süreyi gör
```

### 2. Hız Ayarla
```
1. "Varsayılan sürat kullan" seç
2. 12 knots yaz
```

### 3. Başlangıç Saati
```
1. Tarih simgesine tıkla
2. Tarih ve saat seç
3. Saatlik konumlar oluşur (mor marker'lar)
```

### 4. Analiz Et
```
1. "Rotayı Analiz Et" butonuna bas
2. Backend'den cevap gelir
3. Markdown formatında analiz okunur
```

### 5. NAVTEX Kontrol
```
1. "Navtex" tab'ına geç
2. Duyuruları gör
3. Checkbox ile seç
4. Haritada turuncu marker'ları gör
```

---

## 🐛 Sorun Giderme

### Backend Bağlantı Hatası
```
Error: Analiz API hatası: Connection refused
```

**Çözüm:**
- Backend'in çalıştığından emin ol
- `https://localhost:7279` erişilebilir olmalı
- HTTPS sertifika bypass eklendi (development)

### Paket Hatası
```
Error: Package not found
```

**Çözüm:**
```bash
flutter clean
flutter pub get
```

### Build Hatası
```
Error: .g.dart file not found
```

**Çözüm:**
- `.g.dart` dosyaları zaten manuel oluşturuldu
- `lib/models/` klasöründe .g.dart dosyalarını kontrol et

---

## 📱 Platform Seçenekleri

### Mevcut Cihazları Listele
```bash
flutter devices
```

### Platform Seçerek Çalıştır
```bash
# Windows
flutter run -d windows

# Chrome
flutter run -d chrome

# Edge
flutter run -d edge

# Android (cihaz id ile)
flutter run -d emulator-5554
```

---

## 🔥 Hot Reload Kullanımı

Uygulama çalışırken:
- **r** tuşu: Hot reload (değişiklikleri anında görürsün)
- **R** tuşu: Hot restart (uygulamayı yeniden başlat)
- **q** tuşu: Çıkış

---

## 📊 Performance Tips

### Debug Mode
```bash
flutter run
# Geliştirme için, hot reload var
```

### Release Mode
```bash
flutter run --release
# Daha hızlı, production performansı
```

### Profile Mode
```bash
flutter run --profile
# Performance profiling için
```

---

## 🎯 İlk Test Senaryosu

```
1. ✅ flutter run -d chrome
2. ✅ Haritaya 4 waypoint ekle
   - İlk: 36.0, 28.0 (Rodos yakını)
   - İkinci: 37.0, 29.0
   - Üçüncü: 38.0, 30.0
   - Dördüncü: 39.0, 31.0 (Kuşadası yakını)
3. ✅ Mesafe: ~250 NM görmeli
4. ✅ Varsayılan hız: 12 knots
5. ✅ Süre: ~21 saat görmeli
6. ✅ Başlangıç saati: Bugün saat 10:00
7. ✅ Mor marker'lar (1-21 arası)
8. ✅ Navtex tab → Duyuruları gör
9. ✅ Bir duyuru seç → Haritada turuncu marker
10. ✅ "Analiz Et" → Backend cevabı (Markdown)
```

---

## 🎨 Görsel Kontrol

### Beklenen Görünüm

**Sidebar:**
- Logo: "🧭 NaviGuard"
- Tab'lar: Mavi (aktif), gri (pasif)
- Cards: Koyu gri arka plan
- Butonlar: Mavi (primary), kırmızı (delete)

**Harita:**
- 🟢 İlk waypoint
- 🔵 Ara waypoint'ler
- 🔴 Son waypoint
- 🟢 Midpoint butonları (+)
- 💜 Saatlik marker'lar (+Xh)
- 🟠 NAVTEX marker'lar (⚠️)
- Mavi çizgi (rota)

---

## 📞 Yardım

### Hata Alıyorsanız:
1. `flutter doctor` çalıştır
2. Tüm ✓ işaretli olmalı
3. Backend'in çalıştığını kontrol et
4. `flutter clean && flutter pub get`
5. Tekrar `flutter run`

### Sorular:
- README_TR.md'ye bakın
- PROMPT1-4_COMPLETE.md dosyalarını okuyun
- FINAL_PROJECT_SUMMARY.md'de detaylar var

---

**🎉 Bol şans! Enjoy NaviGuard! 🎉**

*Hazırlayan: AI Assistant*  
*Tarih: 31 Ocak 2026*
