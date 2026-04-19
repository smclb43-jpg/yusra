# AFTEM CAM MOBILE V2

Bu paket, masaüstündeki **AFTEM_CAM_PRO_YENI_ARAYUZ.py** dosyasındaki **Stok** ve **Üretim İzleme** mantığına göre hazırlanmış Flutter proje iskeletidir.

Referans alanlar:
- `production_tracking` tablosu: `item_type, source_id, source_no, customer, project, route_steps, current_step_index, total_qty, total_m2, stage, status, created_at, updated_at`
- Menü açıklamaları: **Stok = Cam stok girişi ve takip**, **Üretim İzle = Üretim sırasındaki plakalar ve aktif siparişler**. fileciteturn6file0 fileciteturn6file2

## Dürüst not
Bu konuşmada gerçek firma logo PNG dosyası erişilebilir değildi. Bu yüzden projeye aynı isimle bir **yer tutucu logo dosyası** eklendi:

`assets/images/aftem_cam_logo.png`

Kendi gerçek logon varsa bunun üstüne aynı adla kopyalayabilirsin.

## Özellikler
- Kurumsal açılış ekranı
- Dashboard
- Stok listeleme
- Stok ekleme / düzenleme / silme
- M2 ve KG hesaplama
- Üretim listeleme
- Üretim kaydı ekleme
- Aşama ilerletme
- Durum: `in_progress` / `completed`
- Yerel SQLite

## Kurulum
1. Flutter SDK kur
2. Android Studio kur
3. Bu klasörü aç
4. Terminalde:
   ```bash
   flutter pub get
   flutter run
   ```

## APK alma
```bash
flutter build apk --release
```

Çıktı:
`build/app/outputs/flutter-apk/app-release.apk`

## Mevcut masaüstü veritabanını bağlamak
Bu sürüm kendi mobil veritabanını oluşturur. İstersen sonraki adımda masaüstündeki `cam_sevkiyat_stok_pro.db` dosyasını içe aktaran sürümü de hazırlayabiliriz.
