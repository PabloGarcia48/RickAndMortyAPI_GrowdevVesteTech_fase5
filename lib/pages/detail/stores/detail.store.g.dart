// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'detail.store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$DetailStore on DetailStoreBase, Store {
  late final _$isLoadingAtom = Atom(
    name: 'DetailStoreBase.isLoading',
    context: context,
  );

  @override
  bool get isLoading {
    _$isLoadingAtom.reportRead();
    return super.isLoading;
  }

  @override
  set isLoading(bool value) {
    _$isLoadingAtom.reportWrite(value, super.isLoading, () {
      super.isLoading = value;
    });
  }

  late final _$characterDetailsAtom = Atom(
    name: 'DetailStoreBase.characterDetails',
    context: context,
  );

  @override
  CharacterDetails? get characterDetails {
    _$characterDetailsAtom.reportRead();
    return super.characterDetails;
  }

  @override
  set characterDetails(CharacterDetails? value) {
    _$characterDetailsAtom.reportWrite(value, super.characterDetails, () {
      super.characterDetails = value;
    });
  }

  late final _$getCharacterDetailsDataAsyncAction = AsyncAction(
    'DetailStoreBase.getCharacterDetailsData',
    context: context,
  );

  @override
  Future<void> getCharacterDetailsData(String nameOrId) {
    return _$getCharacterDetailsDataAsyncAction.run(
      () => super.getCharacterDetailsData(nameOrId),
    );
  }

  @override
  String toString() {
    return '''
isLoading: ${isLoading},
characterDetails: ${characterDetails}
    ''';
  }
}
