// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Item _$ItemFromJson(Map<String, dynamic> json) => _Item(
      id: json['id'] as String?,
      name: json['name'] as String?,
      handle: json['handle'] as String?,
      bio: json['bio'] as String?,
      rawBio: json['rawBio'] as String?,
      avatarUrl: json['avatarUrl'] as String?,
      followersCount: (json['followersCount'] as num?)?.toInt(),
      isVerified: json['isVerified'] as bool?,
      isFollowing: json['isFollowing'] as bool?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$ItemToJson(_Item instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'handle': instance.handle,
      'bio': instance.bio,
      'rawBio': instance.rawBio,
      'avatarUrl': instance.avatarUrl,
      'followersCount': instance.followersCount,
      'isVerified': instance.isVerified,
      'isFollowing': instance.isFollowing,
      'createdAt': instance.createdAt?.toIso8601String(),
    };
