import 'dart:ui';

import 'package:awesome_notifications/awesome_notifications.dart';

class NotificationService {
  static Future<void> initialize() async {
    await AwesomeNotifications().initialize(
      null, // Default icon
      [
        NotificationChannel(
          channelKey: 'emergency_alerts',
          channelName: 'Emergency Alerts',
          channelDescription: 'Critical safety notifications',
          defaultColor: const Color(0xFFD32F2F),
          ledColor: const Color(0xFFD32F2F),
          importance: NotificationImportance.Max,
          playSound: true,
          soundSource: 'resource://raw/res_emergency',
          enableVibration: true,
          vibrationPattern: highVibrationPattern,
        ),
        NotificationChannel(
          channelKey: 'activity_reminders',
          channelName: 'Activity Check',
          channelDescription: 'Reminders to check in',
          defaultColor: const Color(0xFF2E7D32),
          importance: NotificationImportance.High,
        ),
      ],
    );
    
    // Request permissions
    await AwesomeNotifications().isNotificationAllowed().then((isAllowed) {
      if (!isAllowed) {
        AwesomeNotifications().requestPermissionToSendNotifications();
      }
    });
  }
  
  static Future<void> showWarningNotification() async {
    await AwesomeNotifications().createNotification(
      content: NotificationContent(
        id: 1,
        channelKey: 'emergency_alerts',
        title: '⚠️ No Activity Detected',
        body: 'Touch CANCEL within 30 seconds or we will alert your contacts',
        notificationLayout: NotificationLayout.BigText,
        category: NotificationCategory.Alarm,
        wakeUpScreen: true,
        fullScreenIntent: true,
        criticalAlert: true,
      ),
      actionButtons: [
        NotificationActionButton(
          key: 'CANCEL',
          label: 'CANCEL ALERT',
          color: const Color(0xFF2E7D32),
        ),
      ],
    );
  }
}
