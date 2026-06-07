// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trusted_contact_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TrustedContactModelAdapter extends TypeAdapter<TrustedContactModel> {
  @override
  final int typeId = 1;

  @override
  TrustedContactModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TrustedContactModel(
      id: fields[0] as String,
      name: fields[1] as String,
      phoneNumber: fields[2] as String,
      hasConsented: fields[3] as bool,
      consentDate: fields[4] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, TrustedContactModel obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.phoneNumber)
      ..writeByte(3)
      ..write(obj.hasConsented)
      ..writeByte(4)
      ..write(obj.consentDate);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TrustedContactModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
