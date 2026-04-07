import 'package:mobx/mobx.dart';
import 'package:rickmorty/models/character_details.model.dart';
import 'package:rickmorty/services/rickmorty_api.service.dart';

// Include generated file
part 'detail.store.g.dart';

class DetailStore = DetailStoreBase with _$DetailStore;

abstract class DetailStoreBase with Store {
  final _service = RickMortyApiService();

  @observable
  bool isLoading = false;

  @observable
  CharacterDetails? characterDetails;

  @action
  Future<void> getCharacterDetailsData(String nameOrId) async {
    isLoading = true;

    try {
      final character = await _service.getCharacterDetail(nameOrId);
      characterDetails = character;
    } finally {
      isLoading = false;
    }
  }
}
