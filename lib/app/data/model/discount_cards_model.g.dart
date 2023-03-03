// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'discount_cards_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DiscountCardsModelsAdapter extends TypeAdapter<DiscountCardsModels> {
  @override
  final int typeId = 0;

  @override
  DiscountCardsModels read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DiscountCardsModels(
      nameCards: fields[0] as String,
      numberCards: fields[1] as int,
    );
  }

  @override
  void write(BinaryWriter writer, DiscountCardsModels obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.nameCards)
      ..writeByte(1)
      ..write(obj.numberCards);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DiscountCardsModelsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
