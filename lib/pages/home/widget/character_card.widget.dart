import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:image_palette_extractor/image_palette_extractor.dart';
import 'package:rickmorty/colors.dart';
import 'package:rickmorty/models/character.model.dart';
import 'package:rickmorty/pages/home/stores/home.store.dart';

class CharacterCard extends StatefulWidget {
  final Character character;
  final HomeStore store;
  const CharacterCard({
    super.key,
    required this.character,
    required this.store,
  });

  @override
  State<CharacterCard> createState() => _CharacterCardState();
}

class _CharacterCardState extends State<CharacterCard> {
  final _paletteExtractor = ImagePaletteExtractor();

  Color get contentColor {
    return ThemeData.estimateBrightnessForColor(widget.character.color) ==
            Brightness.dark
        ? Colors.white
        : Colors.black;
  }

  @override
  void initState() {
    super.initState();
    loadDominantColor();
  }

  Future<void> loadDominantColor() async {
    try {
      final dominantColor = await _paletteExtractor.extractDominantColorFromUrl(
        widget.character.imageURL,
      );

      if (dominantColor != null && mounted) {
        widget.store.updateCharacterColor(
          characterId: widget.character.id,
          color: dominantColor,
        );
      }
    } catch (_) {
      // Keeps the default background color when extraction fails.
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      key: Key("gridCard"),
      color: surfaceColor,
      elevation: 10,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      clipBehavior: Clip.antiAlias,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 700),
        decoration: BoxDecoration(
          color: widget.character.color,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              widget.character.id,
              style: TextStyle(color: contentColor, fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 15),
            Hero(
              tag: ValueKey(widget.character.id),
              child: CachedNetworkImage(
                key: Key("imageGridCard"),
                imageUrl: widget.character.imageURL,
                height: 130,
              ),
            ),
            const SizedBox(height: 15),
            Text(
              widget.character.name,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: contentColor,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
