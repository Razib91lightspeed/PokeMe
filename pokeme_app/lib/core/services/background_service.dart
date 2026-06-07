import 'package:workmanager/workmanager.dart';
import 'package:awesome_notifications/awesome_notifications.dart';

const String checkActivityTask = "checkActivityTask";
const String sendAlertTask = "sendAlertTask";

@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    switch (task) {
      case checkActivityTask:
        // Check last activity, trigger warning if > 8 hours
        await _checkActivityStatus();
        break;
      case sendAlertTask:
        // Send SMS to trusted contacts
        await _sendEmergencyAlerts();
        break;
    }
    return Future.value(true);
  });
}

Future<void> _checkActivityStatus() async {
  // TODO: Implement activity check logic
  // 1. Read last activity from Hive
  // 2. If > 8 hours, show notification
  // 3. If > 8h + 30s warning, trigger sendAlertTask
}

Future<void> _sendEmergencyAlerts() async {
  // TODO: Implement SMS sending
  // 1. Read trusted contacts from Hive
  // 2. Send SMS to each
  // 3. Schedule 40-min check task
}

class BackgroundService {
  static Future<void> initialize() async {
    await Workmanager().initialize(
      callbackDispatcher,
      isInDebugMode: true,
    );
    
    // Register periodic task (every 15 minutes minimum on iOS)
    await Workmanager().registerPeriodicTask(
      "activity-check",
      checkActivityTask,
      frequency: const Duration(minutes: 15),
      constraints: Constraints(
        networkType: NetworkType.connected,
        requiresBatteryNotLow: false,
      ),
    );
  }
  
  static Future<void> scheduleAlertTask() async {
    await Workmanager().registerOneOffTask(
      "alert-${DateTime.now().millisecondsSinceEpoch}",
      sendAlertTask,
      initialDelay: const Duration(seconds: 30),
    );
  }
}
