# Tetra Pak CBP 30 Speed — تطبيق قاعدة بيانات القطع

## معلومات التطبيق
- **الماكينة:** Tetra Pak® Cardboard Packer 30 Speed
- **رقم الموديل:** 663151-0500
- **إجمالي القطع:** 2,600 قطعة فريدة
- **الأدلة المدمجة:** 5 أدلة (SPC + MM + EM + IM + OM)

---

## خطوات تثبيت Flutter وبناء التطبيق (مجاناً 100%)

### الخطوة 1 — تثبيت Flutter
1. اذهب إلى: https://flutter.dev/docs/get-started/install/windows
2. حمّل Flutter SDK وفك الضغط في `C:\flutter`
3. أضف `C:\flutter\bin` إلى متغير PATH
4. شغّل: `flutter doctor` للتحقق

### الخطوة 2 — تثبيت Android Studio
1. حمّل من: https://developer.android.com/studio
2. ثبّت Android SDK (API 34)
3. ثبّت Flutter Plugin من داخل Android Studio

### الخطوة 3 — بناء التطبيق
```bash
cd tetrapack_cbp30
flutter pub get
flutter build apk --release
```

### الخطوة 4 — نقل APK للجهاز
الملف سيكون في:
```
build/app/outputs/flutter-apk/app-release.apk
```
انقله للجهاز وثبّته مباشرة.

---

## هيكل الملفات
```
lib/
├── main.dart                    ← نقطة الدخول
├── theme.dart                   ← الألوان والتصميم
├── models/
│   └── part.dart                ← نموذج بيانات القطعة
├── data/
│   ├── parts_data.dart          ← 2,600 قطعة (من 5 أدلة)
│   └── search_service.dart      ← محرك البحث
└── screens/
    ├── splash_screen.dart       ← شاشة البداية
    ├── home_screen.dart         ← الشاشة الرئيسية + البحث
    └── part_detail_screen.dart  ← تفاصيل القطعة
```

---

## المصادر
| الكود | الدليل | الصفحات | القطع |
|-------|--------|---------|-------|
| SPC | Spare Parts Catalogue | 1,769 | 2,426 |
| MM | Maintenance Manual | 1,247 | 316 |
| EM | Electrical Manual | 321 | 27 |
| IM | Installation Manual | 347 | 18 |
| OM | Operation Manual | 261 | 35 |

---

## المميزات
- ✅ بحث فوري بالاسم أو رقم البارت
- ✅ فلترة حسب النوع (قطع غيار / كهرباء / محامل ...)
- ✅ يعمل أوفلاين 100% بدون إنترنت
- ✅ تصميم داكن مناسب لبيئة المصنع
- ✅ نسخ رقم البارت بنقرة واحدة
- ✅ يعمل على أي أندرويد 5.0+

---

**Tetra Pak® هي علامة تجارية مسجلة لـ Tetra Pak International S.A.**
