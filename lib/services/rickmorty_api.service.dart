import 'dart:io';

import 'package:dio/dio.dart';
import 'package:rickmorty/models/character_details.model.dart';
import 'package:rickmorty/models/character_response.model.dart';

class RickMortyApiService {
  late final Dio _dio;

  RickMortyApiService() {
    _dio = Dio(
      BaseOptions(baseUrl: "https://rickandmortyapi.com/api"),
    );
  }

  Future<CharacterDetails> getCharacterDetail(String nameOrId) async {
    final response = await _dio.get("/character/$nameOrId");

    if (response.statusCode != HttpStatus.ok) {
      throw Exception("Erro ao buscar os detalhes do personagem na API");
    }

    return CharacterDetails.fromMap(response.data);
  }

  Future<CharacterResponse> loadCharacters({required int page}) async {
    final response = await _dio.get(
      "/character",
      queryParameters: {"page": page},
    );

    if (response.statusCode != HttpStatus.ok) {
      throw Exception("Erro ao buscar dados na API");
    }

    return CharacterResponse.fromMap(response.data);
  }
}
