import 'package:hive/hive.dart';

part 'trusted_contact_model.g.dart';

@HiveType(typeId: 1)
class TrustedContactModel extends HiveObject {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final String name;
  
  @HiveField(2)
  final String phoneNumber;
  
  @HiveField(3)
  final bool hasConsented;
  
  @HiveField(4)
  final DateTime? consentDate;

  TrustedContactModel({
    required this.id,
    required this.name,
    required this.phoneNumber,
    this.hasConsented = false,
    this.consentDate,
  });
}
