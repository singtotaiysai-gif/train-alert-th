# แอปแจ้งเตือนรถไฟฟ้า (Train Alert TH)

## สรุปสถานะโปรเจกต์

โค้ดทั้งหมดเขียนเสร็จแล้ว **ยังไม่ได้รัน** เนื่องจาก Flutter SDK ยังไม่ได้ติดตั้ง
IDE errors ที่เห็นอยู่ทั้งหมดจะหายไปทันทีหลังรัน `flutter pub get`

---

## วิธีเริ่มต้นใช้งาน (Setup)

### 1. ติดตั้ง Flutter SDK
```
https://docs.flutter.dev/get-started/install/windows
```
- ดาวน์โหลด Flutter SDK และแตกไฟล์ เช่น `C:\flutter`
- เพิ่ม `C:\flutter\bin` ใน PATH
- รัน `flutter doctor` เพื่อตรวจสอบ

### 2. ติดตั้ง dependencies
```bash
cd "d:\App แจ้งเตือนบนรถไฟฟ้า"
flutter pub get
```

### 3. รันแอป
```bash
# Android (ต้องต่อมือถือหรือเปิด Emulator)
flutter run

# Build APK สำหรับติดตั้งเอง
flutter build apk --release

# Build iOS (ต้องใช้ macOS + Xcode)
flutter build ios --release
```

---

## สถาปัตยกรรม (Architecture)

### Stack
| Layer | Technology |
|-------|-----------|
| Framework | Flutter 3.x (Dart) |
| State Management | Provider 6.x |
| GPS | geolocator 12.x |
| Notifications | flutter_local_notifications 17.x |
| Background Service | flutter_background_service 5.x |
| Vibration | vibration 2.x |
| Settings Storage | shared_preferences 2.x |

### โครงสร้างไฟล์
```
lib/
├── main.dart                        ← Entry point, Provider setup
├── models/
│   ├── station.dart                 ← Station data model
│   └── train_line.dart              ← TrainLine data model
├── data/
│   └── bangkok_stations.dart        ← ข้อมูลสถานีทุกสายพร้อม GPS coordinates
├── providers/
│   └── app_provider.dart            ← Global state (ChangeNotifier)
├── services/
│   ├── location_service.dart        ← GPS tracking + proximity check
│   └── notification_service.dart    ← Local notifications + vibration
└── screens/
    ├── home_screen.dart             ← หน้าหลัก (setup + tracking view)
    ├── select_line_screen.dart      ← เลือกสาย
    ├── select_station_screen.dart   ← เลือกสถานี (ต้นทาง/ปลายทาง)
    ├── active_tracking_screen.dart  ← หน้าติดตาม GPS
    └── settings_screen.dart        ← ตั้งค่าแจ้งเตือน + ระยะ

android/app/src/main/AndroidManifest.xml  ← Permissions Android
ios/Runner/Info.plist                     ← Permissions iOS
```

---

## ฟีเจอร์ที่ทำแล้ว

### หน้าหลัก (Home Screen)
- Card แสดง 3 ขั้นตอน: เลือกสาย → ต้นทาง → ปลายทาง
- ปุ่ม "เริ่มติดตาม GPS" จะ enable เมื่อเลือกครบ
- รองรับ state tracking และ arrived

### เลือกสาย (Select Line)
- แสดงทุกสายพร้อมสี brand colors
- แสดงจำนวนสถานี และชื่อผู้ให้บริการ

### เลือกสถานี (Select Station)
- **โหมดต้นทาง**: ดึง GPS → เรียงสถานีตามระยะห่าง → ติดป้าย "ใกล้สุด"
- **โหมดปลายทาง**: เรียงตาม order ของสาย
- ค้นหาได้ทั้งภาษาไทยและอังกฤษ
- แสดงระยะห่างจาก GPS ปัจจุบัน
- ป้อง duplicate (ห้ามเลือกสถานีเดียวกันเป็นต้นทางและปลายทาง)

### ติดตาม GPS (Active Tracking)
- แสดง status card (กำลังติดตาม / ถึงแล้ว)
- แสดงเส้นทาง ต้นทาง → ปลายทาง
- Progress bar แสดงระยะห่างที่เหลือ
- ปุ่มหยุดติดตาม

### ตั้งค่า (Settings)
- **รูปแบบแจ้งเตือน**: เสียง+สั่น / เสียงอย่างเดียว / สั่นอย่างเดียว / ไม่มีเสียง
- **ระยะแจ้งเตือน**: 200 / 300 / 500 / 800 / 1000 เมตร
- บันทึกอัตโนมัติด้วย SharedPreferences

---

## ข้อมูลสถานี (Station Data)

### สายที่รองรับ (8 สาย)
| สาย | ชื่อ | จำนวนสถานี | สี |
|-----|------|-----------|-----|
| BTS-S | BTS สายสุขุมวิท | 30 | เขียวอ่อน #76B743 |
| BTS-L | BTS สายสีลม | 13 | เขียวเข้ม #007A4D |
| Gold | BTS สายสีทอง | 3 | ทอง #BF8F00 |
| MRT-B | MRT สายสีน้ำเงิน | 36 | น้ำเงิน #1A3A8A |
| MRT-P | MRT สายสีม่วง | 11 | ม่วง #7B2C8C |
| MRT-Y | MRT สายสีเหลือง | 10 | เหลือง #F5C518 |
| MRT-K | MRT สายสีชมพู | 8 | ชมพู #E91E8C |
| ARL | Airport Rail Link | 8 | แดงเข้ม #9D1A1E |

> **หมายเหตุ**: พิกัด GPS เป็นข้อมูลโดยประมาณ
> ควรตรวจสอบกับแหล่งข้อมูลทางการก่อนนำไปใช้จริง

---

## Logic การแจ้งเตือน

```
GPS Position Update (ทุก 50 เมตร)
    ↓
คำนวณ distanceBetween(currentPos, destinationStation)
    ↓
if distance <= alertDistance AND !hasAlerted AND isTracking
    ↓
    → showArrivalAlert (notification + vibration)
    → markAlerted() → state = arrived
    → cancelTrackingNotification()
```

---

## Permissions ที่ต้องการ

### Android
- `ACCESS_FINE_LOCATION` — GPS แม่นยำ
- `ACCESS_BACKGROUND_LOCATION` — GPS ขณะล็อกหน้าจอ (Android 10+)
- `FOREGROUND_SERVICE_LOCATION` — foreground service
- `POST_NOTIFICATIONS` — แจ้งเตือน (Android 13+)
- `VIBRATE` — สั่น

### iOS
- `NSLocationWhenInUseUsageDescription`
- `NSLocationAlwaysAndWhenInUseUsageDescription`
- UIBackgroundModes: `location`, `fetch`

---

## สิ่งที่ควรทำต่อ (Next Steps)

1. **ติดตั้ง Flutter SDK** และรัน `flutter pub get`
2. **ตรวจสอบพิกัด GPS** ของสถานี — เปรียบเทียบกับ Google Maps
3. **เพิ่มสถานี MRT Yellow/Pink** ที่ยังไม่ครบถ้วน
4. **App icon** — สร้าง icon แทน default
5. **ทดสอบบนมือถือจริง** — GPS และ notification ต้องทดสอบบน device
6. **iOS Background Location** — อาจต้องปรับ `CLLocationManager` เพิ่มเติม
7. **เพิ่ม MRT Red Line** (สายสีแดง Rangsit–Mahachai) เมื่อเปิดให้บริการครบ

---

## ข้อจำกัดที่ทราบ

- **iOS background**: ระบบ iOS อาจ suspend app ขณะล็อกหน้าจอ → GPS อาจไม่ update ทุก 50 เมตร ควรใช้ `significant location changes` เป็น fallback
- **Battery**: GPS tracking ต่อเนื่องใช้แบตเตอรี่สูง — distanceFilter 50 เมตรช่วยลดการ wake
- **พิกัดสถานี**: ใช้ค่าโดยประมาณ — ควรอัปเดตด้วยพิกัดจากแหล่งทางการ
