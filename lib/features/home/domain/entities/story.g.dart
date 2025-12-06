// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'story.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class StoryAdapter extends TypeAdapter<Story> {
  @override
  final int typeId = 0;

  @override
  Story read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Story(
      id: fields[0] as int,
      title: fields[1] as String?,
      description: fields[2] as String?,
      type: fields[3] as String?,
      author: fields[4] as String?,
      content: fields[5] as String?,
      featured: fields[6] as String?,
      views: fields[7] as int?,
      editorsPick: fields[8] as String?,
      topStory: fields[9] as String?,
      category: fields[10] as CategoryModel?,
      bannerImage: fields[11] as String?,
      createdAt: fields[12] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, Story obj) {
    writer
      ..writeByte(13)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.description)
      ..writeByte(3)
      ..write(obj.type)
      ..writeByte(4)
      ..write(obj.author)
      ..writeByte(5)
      ..write(obj.content)
      ..writeByte(6)
      ..write(obj.featured)
      ..writeByte(7)
      ..write(obj.views)
      ..writeByte(8)
      ..write(obj.editorsPick)
      ..writeByte(9)
      ..write(obj.topStory)
      ..writeByte(10)
      ..write(obj.category)
      ..writeByte(11)
      ..write(obj.bannerImage)
      ..writeByte(12)
      ..write(obj.createdAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StoryAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
