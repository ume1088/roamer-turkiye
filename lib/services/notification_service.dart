import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

/// Wraps flutter_local_notifications so screens stay simple.
class NotificationService {
  static final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  static bool _ready = false;

  // How our notifications look on Android.
  static const NotificationDetails _details = NotificationDetails(
    android: AndroidNotificationDetails(
      'roamer_reminders',
      'Trip reminders',
      channelDescription: 'Reminders from Roamer Türkiye',
      importance: Importance.high,
      priority: Priority.high,
    ),
  );

  /// Must run before any other call. Safe to call many times.
  static Future<void> init() async {
    if (_ready) return;
    tz_data.initializeTimeZones();
    const settings = InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
    );
    await _plugin.initialize(settings: settings);
    _ready = true;
  }

  /// Asks Android 13+ for permission. Returns true if allowed.
  static Future<bool> requestPermission() async {
    await init();
    final android = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    final granted = await android?.requestNotificationsPermission();
    return granted ?? true;
  }

  /// Shows a notification immediately (the "Test Notification" button).
  static Future<void> showTest() async {
    await init();
    await _plugin.show(
      id: 0,
      title: 'Roamer Türkiye',
      body: 'Test notification: your reminders are working!',
      notificationDetails: _details,
    );
  }

  /// Schedules a one-time reminder for the given local date and time.
  static Future<void> schedule({
    required int id,
    required String title,
    required DateTime when,
  }) async {
    await init();
    // Work out how long from now, then add that to the current moment.
    final delay = when.difference(DateTime.now());
    final scheduled = tz.TZDateTime.now(tz.UTC).add(delay);

    await _plugin.zonedSchedule(
      id: id,
      title: 'Roamer Türkiye reminder',
      body: title,
      scheduledDate: scheduled,
      notificationDetails: _details,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
    );
  }

  static Future<void> cancel(int id) async {
    await init();
    await _plugin.cancel(id: id);
  }

  static Future<void> cancelAll() async {
    await init();
    await _plugin.cancelAll();
  }
}
