import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:image_palette_extractor/image_palette_extractor.dart';
import 'package:rickmorty/models/character.model.dart';
import 'package:rickmorty/pages/home/stores/home.store.dart';

class CharacterListCard extends StatefulWidget {
  final Character character;
  final HomeStore store;

  const CharacterListCard({
    super.key,
    required this.character,
    required this.store,
  });

  @override
  State<CharacterListCard> createState() => _CharacterListCardState();
}

class _CharacterListCardState extends State<CharacterListCard> {
  final _paletteExtractor = ImagePaletteExtractor();

  Color get contentColor {
    return ThemeData.estimateBrightnessForColor(widget.character.color) ==
            Brightness.dark
        ? Colors.white
        : const Color(0xFF2D2D2D);
  }

  Color get secondaryColor => contentColor.withValues(alpha: 0.7);

  Color get statusColor {
    switch (widget.character.status.toLowerCase()) {
      case 'alive':
        return const Color(0xFF46C255);
      case 'dead':
        return const Color(0xFFE74C3C);
      default:
        return secondaryColor;
    }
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
      // Keeps the current background color when extraction fails.
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      key: Key("listCard"),
      margin: EdgeInsets.zero,
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      clipBehavior: Clip.antiAlias,
      child: Container(
        height: 152,
        decoration: BoxDecoration(
          color: widget.character.color,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 122,
              height: double.infinity,
              child: Hero(
                tag: ValueKey(widget.character.id),
                child: CachedNetworkImage(
                  key: Key("imageListCard"),
                  imageUrl: widget.character.imageURL,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 14, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.character.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: contentColor,
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            color: statusColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            '${widget.character.status} - ${widget.character.species}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: secondaryColor,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.character.gender,
                      style: TextStyle(
                        color: secondaryColor,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const Spacer(),
                    Align(
                      alignment: Alignment.bottomRight,
                      child: Text(
                        widget.character.id,
                        style: TextStyle(
                          color: secondaryColor,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
