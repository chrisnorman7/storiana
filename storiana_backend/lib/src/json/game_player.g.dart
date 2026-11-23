// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_player.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GamePlayer _$GamePlayerFromJson(Map<String, dynamic> json) => GamePlayer(
  id: json['id'] as String,
  startingPointId: (json['startingPointId'] as num).toInt(),
  roomId: (json['roomId'] as num).toInt(),
  worldFlagValues: (json['worldFlagValues'] as Map<String, dynamic>).map(
    (k, e) => MapEntry(int.parse(k), (e as num).toInt()),
  ),
);

Map<String, dynamic> _$GamePlayerToJson(GamePlayer instance) =>
    <String, dynamic>{
      'id': instance.id,
      'startingPointId': instance.startingPointId,
      'roomId': instance.roomId,
      'worldFlagValues': instance.worldFlagValues.map(
        (k, e) => MapEntry(k.toString(), e),
      ),
    };
