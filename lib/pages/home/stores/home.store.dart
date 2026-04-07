import 'package:flutter/material.dart';
import 'package:mobx/mobx.dart';
import 'package:rickmorty/models/character.model.dart';
import 'package:rickmorty/services/rickmorty_api.service.dart';

// Include generated file
part 'home.store.g.dart';

// This is the class used by rest of your codebase
class HomeStore = HomeStoreBase with _$HomeStore;

// The store-class
abstract class HomeStoreBase with Store {
  final _service = RickMortyApiService();

  int page = 1;
  bool hasMore = true;

  @observable
  bool isLoading = false;

  @observable
  ObservableList<Character> characters = <Character>[].asObservable();

  @observable
  String? search;

  @computed
  List<Character> get filteredCharacters {
    if (search == null || search!.trim().isEmpty) {
      return characters.toList();
    }

    final query = search!.toLowerCase().trim();

    return characters
        .where(
          (character) =>
              character.name.toLowerCase().contains(query) ||
              character.species.toLowerCase().contains(query) ||
              character.id == query,
        )
        .toList();
  }

  @action
  void setSearch(String? text) => search = text;

  @action
  Future<void> loadCharacters() async {
    if (isLoading || !hasMore) {
      return;
    }

    isLoading = true;

    try {
      final characterResponse = await _service.loadCharacters(page: page);
      page += 1;
      hasMore = characterResponse.next != null;
      characters.addAll(characterResponse.results);
    } finally {
      isLoading = false;
    }
  }

  @action
  void updateCharacterColor({
    required String characterId,
    required Color color,
  }) {
    final indexCharacter = characters.indexWhere(
      (character) => character.id == characterId,
    );
    characters[indexCharacter] = characters[indexCharacter].copyWith(
      color: color,
    );
  }
}
