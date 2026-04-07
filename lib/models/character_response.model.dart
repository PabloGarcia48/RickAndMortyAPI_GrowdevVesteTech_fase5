import 'package:rickmorty/models/character.model.dart';

class CharacterResponse {
  final int count;
  final String? next;
  final String? previous;
  final List<Character> results;

  CharacterResponse({
    required this.count,
    this.next,
    this.previous,
    required this.results,
  });

  factory CharacterResponse.fromMap(Map<String, dynamic> data) {
    final info = data["info"] as Map<String, dynamic>;

    return CharacterResponse(
      count: info["count"],
      next: info["next"],
      previous: info["previous"],
      results: (data["results"] as List)
          .map((character) => Character.fromMap(character))
          .toList(),
    );
  }
}
