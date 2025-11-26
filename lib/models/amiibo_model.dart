import 'dart:convert';
import 'package:hive_flutter/hive_flutter.dart';

part 'amiibo_model.g.dart';

@HiveType(typeId: 0)
class Amiibo {
  @HiveField(0)
  final String head;
  @HiveField(1)
  final String tail;
  @HiveField(2)
  final String name;
  @HiveField(3)
  final String image;
  @HiveField(4)
  final String gameSeries;
  @HiveField(5)
  final String amiiboSeries;
  @HiveField(6)
  final String character;
  @HiveField(7)
  final String type;
  @HiveField(8)
  final Map<String, String>? release;

  Amiibo({
    required this.head,
    required this.tail,
    required this.name,
    required this.image,
    required this.gameSeries,
    required this.amiiboSeries,
    required this.character,
    required this.type,
    this.release,
  });

  factory Amiibo.fromJson(Map<String, dynamic> json) {
    final releaseJson = json['release'] as Map<String, dynamic>?;

    final Map<String, String>? releaseMap = releaseJson?.map(
      (key, value) => MapEntry(key, (value ?? '') as String),
    );

    return Amiibo(
      head: json['head'] ?? '',
      tail: json['tai?l'] ?? '',
      name: json['name'] ?? 'N/A',
      image: json['image'] ?? '',
      gameSeries: json['gameSeries'] ?? 'N/A',
      amiiboSeries: json['amiiboSeries'] ?? 'N/A',
      character: json['character'] ?? 'N/A',
      type: json['type'] ?? 'N/A',
      release: releaseMap,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'head': head,
      'tail': tail,
      'name': name,
      'image': image,
      'gameSeries': gameSeries,
      'amiiboSeries': amiiboSeries,
      'character': character,
      'type': type,
      'release': release,
    };
  }
}
