import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:rickmorty/colors.dart';
import 'package:rickmorty/pages/detail/detail.page.dart';
import 'package:rickmorty/pages/home/stores/home.store.dart';
import 'package:rickmorty/pages/home/widget/character_card.widget.dart';
import 'package:rickmorty/pages/home/widget/character_list_card.widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final store = HomeStore();
  final scrollController = ScrollController();
  bool isGridView = true;

  @override
  void initState() {
    super.initState();
    store.loadCharacters();
    scrollController.addListener(scrollListener);
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  void scrollListener() {
    if (scrollController.offset >= scrollController.position.maxScrollExtent &&
        !scrollController.position.outOfRange) {
      store.loadCharacters();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            children: [
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Rick and Morty",
                  style: TextStyle(
                    color: primaryColor,
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                "Pesquise personagens por nome, espécie ou identificador",
                style: TextStyle(color: primaryColor, fontSize: 18),
              ),
              const SizedBox(height: 20),
              TextField(
                key: Key("Filtro"),
                decoration: InputDecoration(
                  hintText: "Nome, espécie ou ID",
                  hintStyle: const TextStyle(color: primaryColor),
                  filled: true,
                  fillColor: surfaceColor,
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  prefixIcon: const Icon(Icons.search, color: primaryColor),
                ),
                style: const TextStyle(color: primaryColor),
                onChanged: store.setSearch,
              ),
              const SizedBox(height: 20),
              Align(
                alignment: Alignment.centerRight,
                child: IconButton(
                  onPressed: () {
                    setState(() {
                      isGridView = !isGridView;
                    });
                  },
                  icon: Icon(
                    isGridView ? Icons.list : Icons.grid_view,
                    color: primaryColor,
                  ),
                ),
              ),
              Observer(
                builder: (context) {
                  return Expanded(
                    child: isGridView
                        ? GridView.builder(
                            key: const Key("gridView"),
                            controller: scrollController,
                            itemCount: store.filteredCharacters.length + 1,
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  childAspectRatio: 2 / 2.8,
                                ),
                            itemBuilder: (ctx, index) {
                              if (index < store.filteredCharacters.length) {
                                final character =
                                    store.filteredCharacters[index];
                                return InkWell(
                                  onTap: () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (ctx) =>
                                            DetailPage(character: character),
                                      ),
                                    );
                                  },
                                  child: CharacterCard(
                                    character: character,
                                    store: store,
                                  ),
                                );
                              }
                              return store.isLoading
                                  ? const Center(
                                      child: CircularProgressIndicator(
                                        color: primaryColor,
                                      ),
                                    )
                                  : const SizedBox.shrink();
                            },
                          )
                        : ListView.builder(
                            key: const Key("listView"),
                            controller: scrollController,
                            itemCount: store.filteredCharacters.length + 1,
                            itemBuilder: (ctx, index) {
                              if (index < store.filteredCharacters.length) {
                                final character =
                                    store.filteredCharacters[index];
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 16),
                                  child: InkWell(
                                    onTap: () {
                                      Navigator.of(context).push(
                                        MaterialPageRoute(
                                          builder: (ctx) =>
                                              DetailPage(character: character),
                                        ),
                                      );
                                    },
                                    child: SizedBox(
                                      height: 152,
                                      width: double.infinity,
                                      child: CharacterListCard(
                                        character: character,
                                        store: store,
                                      ),
                                    ),
                                  ),
                                );
                              }
                              return store.isLoading
                                  ? const Center(
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(
                                          vertical: 16,
                                        ),
                                        child: CircularProgressIndicator(
                                          color: primaryColor,
                                        ),
                                      ),
                                    )
                                  : const SizedBox.shrink();
                            },
                          ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
