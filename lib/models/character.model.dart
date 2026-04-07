import 'package:flutter/material.dart';

class Character {
  final int characterId;
  final String name;
  final String imageURL;
  final String status;
  final String species;
  final String gender;
  final Color color;

  String get id => characterId.toString();

  Character({
    required this.characterId,
    required this.name,
    required this.imageURL,
    required this.status,
    required this.species,
    required this.gender,
    this.color = Colors.white,
  });

  factory Character.fromMap(Map<String, dynamic> data) {
    return Character(
      characterId: data["id"],
      name: data["name"],
      imageURL: data["image"],
      status: data["status"],
      species: data["species"],
      gender: data["gender"],
    );
  }

  Character copyWith({
    int? characterId,
    String? name,
    String? imageURL,
    String? status,
    String? species,
    String? gender,
    Color? color,
  }) {
    return Character(
      characterId: characterId ?? this.characterId,
      name: name ?? this.name,
      imageURL: imageURL ?? this.imageURL,
      status: status ?? this.status,
      species: species ?? this.species,
      gender: gender ?? this.gender,
      color: color ?? this.color,
    );
  }
}
