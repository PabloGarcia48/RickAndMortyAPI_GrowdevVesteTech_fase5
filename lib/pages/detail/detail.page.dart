import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:rickmorty/colors.dart';
import 'package:rickmorty/models/character.model.dart';
import 'package:rickmorty/pages/detail/stores/detail.store.dart';

class DetailPage extends StatefulWidget {
  final Character character;

  const DetailPage({super.key, required this.character});

  Color get contentColor {
    return ThemeData.estimateBrightnessForColor(character.color) ==
            Brightness.dark
        ? Colors.white
        : const Color(0xFF2D2D2D);
  }

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  final DetailStore store = DetailStore();

  @override
  void initState() {
    super.initState();
    store.getCharacterDetailsData(widget.character.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: widget.character.color,
            iconTheme: IconThemeData(color: widget.contentColor),
            pinned: false,
            floating: true,
            collapsedHeight: 60,
            expandedHeight: 300,
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: ValueKey(widget.character.id),
                child: CachedNetworkImage(
                  key: Key("imagedetails"),
                  imageUrl: widget.character.imageURL,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(color: surfaceColor),
                  errorWidget: (context, url, error) => Container(
                    color: surfaceColor,
                    alignment: Alignment.center,
                    child: const Icon(
                      Icons.broken_image_outlined,
                      color: primaryColor,
                      size: 40,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Observer(
            builder: (ctx) {
              final details = store.characterDetails;

              if (store.isLoading || details == null) {
                return const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 24),
                    child: LinearProgressIndicator(color: primaryColor),
                  ),
                );
              }

              return SliverPadding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                sliver: SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Center(
                        child: Text(
                          "${details.name.toUpperCase()} | #${details.id.toString()}",
                          style: const TextStyle(
                            fontSize: 22,
                            color: primaryColor,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Center(
                        child: Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: [
                            Chip(
                              label: Text(details.status),
                              labelStyle: const TextStyle(
                                color: backgroundColor,
                              ),
                              backgroundColor: widget.character.color,
                              shape: const StadiumBorder(),
                            ),
                            Chip(
                              label: Text(details.species),
                              labelStyle: const TextStyle(
                                color: backgroundColor,
                              ),
                              backgroundColor: widget.character.color,
                              shape: const StadiumBorder(),
                            ),
                            Chip(
                              label: Text(details.gender),
                              labelStyle: const TextStyle(
                                color: backgroundColor,
                              ),
                              backgroundColor: widget.character.color,
                              shape: const StadiumBorder(),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Última Localização conhecida:",
                              style: TextStyle(fontSize: 16),
                            ),
                            Text(
                              details.location,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 12),
                            const Text(
                              "Local de Origem:",
                              style: TextStyle(fontSize: 16),
                            ),
                            Text(
                              details.origin,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 12),
                            const Text(
                              "Quantidade de vezes que aparece:",
                              style: TextStyle(fontSize: 16),
                            ),
                            Text(
                              "${details.episodeCount.toString()} episódios",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
