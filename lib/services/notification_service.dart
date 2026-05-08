import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:vibration/vibration.dart';
import '../providers/app_provider.dart';

class NotificationService {
  static final _plugin = FlutterLocalNotificationsPlugin();

  static Future<void> initialize() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const ios = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );
    await _plugin.initialize(
      const InitializationSettings(android: android, iOS: ios),
    );
  }

  static Future<void> requestPermissions() async {
    await _plugin
        .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(alert: true, badge: true, sound: true);
    await _plugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();
  }

  static Future<void> showArrivalAlert({
    required String stationNameTh,
    required String stationNameEn,
    required NotificationMode mode,
  }) async {
    if (mode == NotificationMode.vibrationOnly ||
        mode == NotificationMode.soundAndVibration) {
      final hasVibrator = await Vibration.hasVibrator() ?? false;
      if (hasVibrator) {
        // Long-short-long pattern for arrival
        Vibration.vibrate(pattern: [0, 800, 200, 400, 200, 800]);
      }
    }

    if (mode == NotificationMode.silent) return;

    const androidDetails = AndroidNotificationDetails(
      'train_alert_channel',
      'แจ้งเตือนรถไฟฟ้า',
      channelDescription: 'แจ้งเตือนเมื่อใกล้ถึงสถานีปลายทาง',
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
      enableVibration: false, // handled manually above
      icon: '@mipmap/ic_launcher',
    );

    const androidSilentDetails = AndroidNotificationDetails(
      'train_alert_channel',
      'แจ้งเตือนรถไฟฟ้า',
      channelDescription: 'แจ้งเตือนเมื่อใกล้ถึงสถานีปลายทาง',
      importance: Importance.max,
      priority: Priority.high,
      playSound: false,
      enableVibration: false,
      icon: '@mipmap/ic_launcher',
    );

    final useSound = mode != NotificationMode.vibrationOnly;
    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: false,
      presentSound: true,
    );

    await _plugin.show(
      1,
      'ใกล้ถึงสถานีปลายทางแล้ว!',
      'เตรียมลงที่สถานี $stationNameTh ($stationNameEn)',
      NotificationDetails(
        android: useSound ? androidDetails : androidSilentDetails,
        iOS: iosDetails,
      ),
    );
  }

  static Future<void> showTrackingNotification(String stationNameTh) async {
    const androidDetails = AndroidNotificationDetails(
      'train_tracking_channel',
      'กำลังติดตาม GPS',
      channelDescription: 'แสดงขณะติดตามตำแหน่งเพื่อแจ้งเตือน',
      importance: Importance.low,
      priority: Priority.low,
      ongoing: true,
      playSound: false,
      icon: '@mipmap/ic_launcher',
    );
    await _plugin.show(
      2,
      'กำลังติดตาม GPS',
      'ปลายทาง: $stationNameTh',
      const NotificationDetails(android: androidDetails),
    );
  }

  static Future<void> cancelTrackingNotification() async {
    await _plugin.cancel(2);
  }
}
