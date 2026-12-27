import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest_all.dart' as tz;

import '../../features/medicine/data/models/medicine_model.dart';

class NotificationService {
  final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  Future<void> initialize() async {
    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );

    const initializationSetting = InitializationSettings(
      android: androidSettings,
    );

    await _notificationsPlugin.initialize(settings: initializationSetting);
  }

  //Request for notification permission
  Future<void> requestPermission() async {
    await _notificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestNotificationsPermission();
  }

  //For openNotification Setting
  Future<void> openNotificationSetting() async {
    await _notificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.openAppNotificationSettings();
  }

  //for getting local timezone

  Future<void> configureTimeZone() async {
    //load timezone database
    tz.initializeTimeZones();

    //get phone Current Timezone
    final timeZoneInfo = await FlutterTimezone.getLocalTimezone();

    //set Phone TimeZone as default TimeZone
    tz.setLocalLocation(tz.getLocation(timeZoneInfo.identifier));
  }

  //schedule notification
  Future<void> scheduleExpiryReminder(
    List<MedicineModel> upcomingMedicines,
  ) async {
    // No upcoming medicines: cancel notification
    if (upcomingMedicines.isEmpty) {
      await _notificationsPlugin.cancel(id: 999);
      return;
    }

    final now = tz.TZDateTime.now(tz.local);

    final medicineMessages = upcomingMedicines.map((medicine) {
      final expiry = medicine.expiryDate;

      final today = DateTime(now.year, now.month, now.day);

      final expiryDate = DateTime(expiry.year, expiry.month, expiry.day);

      final daysLeft = expiryDate.difference(today).inDays;

      return '${medicine.name} - $daysLeft days left';
    }).toList();

    final body = medicineMessages.join('\n');

    const androidDetail = AndroidNotificationDetails(
      'medicine_expiry_reminder',
      'Medicine Expiry Reminder',
      channelDescription: 'Daily medicine expiry reminders',
      priority: Priority.high,
      importance: Importance.max,
    );

    const notificationDetail = NotificationDetails(android: androidDetail);

    var scheduledDate = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      16,
      15,
    );

    if (!scheduledDate.isAfter(now)) {
      scheduledDate = scheduledDate.add(const Duration(days: 1));
    }

    await _notificationsPlugin.zonedSchedule(
      id: 999,
      title: 'Medicine Expiry Reminder',
      body: body,
      scheduledDate: scheduledDate,
      notificationDetails: notificationDetail,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }
}
