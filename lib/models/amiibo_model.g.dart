// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'amiibo_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class AmiiboAdapter extends TypeAdapter<Amiibo> {
  @override
  final int typeId = 0;

  @override
  Amiibo read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Amiibo(
      head: fields[0] as String,
      tail: fields[1] as String,
      name: fields[2] as String,
      image: fields[3] as String,
      gameSeries: fields[4] as String,
      amiiboSeries: fields[5] as String,
      character: fields[6] as String,
      type: fields[7] as String,
      release: (fields[8] as Map?)?.cast<String, String>(),
    );
  }

  @override
  void write(BinaryWriter writer, Amiibo obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.head)
      ..writeByte(1)
      ..write(obj.tail)
      ..writeByte(2)
      ..write(obj.name)
      ..writeByte(3)
      ..write(obj.image)
      ..writeByte(4)
      ..write(obj.gameSeries)
      ..writeByte(5)
      ..write(obj.amiiboSeries)
      ..writeByte(6)
      ..write(obj.character)
      ..writeByte(7)
      ..write(obj.type)
      ..writeByte(8)
      ..write(obj.release);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AmiiboAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
