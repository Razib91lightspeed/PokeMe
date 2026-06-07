import 'package:hive/hive.dart';

part 'activity_model.g.dart';

@HiveType(typeId: 2)
class ActivityModel extends HiveObject {
  @HiveField(0)
  final DateTime timestamp;
  
  @HiveField(1)
  final String activityType; // 'screen_on', 'app_open', 'manual_checkin', 'button_press'
  
  @HiveField(2)
  final String? deviceId;

  ActivityModel({
    required this.timestamp,
    required this.activityType,
    this.deviceId,
  });
}
