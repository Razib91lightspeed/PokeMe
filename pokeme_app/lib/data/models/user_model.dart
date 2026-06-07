import 'package:hive/hive.dart';

part 'user_model.g.dart';

@HiveType(typeId: 0)
class UserModel extends HiveObject {
  @HiveField(0)
  final String uid;
  
  @HiveField(1)
  final String phoneNumber;
  
  @HiveField(2)
  final String name;
  
  @HiveField(3)
  final String? emergencyInfo;
  
  @HiveField(4)
  final DateTime createdAt;

  UserModel({
    required this.uid,
    required this.phoneNumber,
    required this.name,
    this.emergencyInfo,
    required this.createdAt,
  });
}
