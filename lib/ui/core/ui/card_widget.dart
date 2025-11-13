import 'package:digimon_story_time_stranger_wiki_evolutions/ui/core/ui/image_widget.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/core/ui/text_widget.dart';
import 'package:flutter/material.dart';

class DigimonCard extends StatelessWidget {
  final String name;
  final String imageUrl;
  final VoidCallback? onTap;
  final bool isFavorite;

  const DigimonCard({
    super.key,
    required this.name,
    required this.imageUrl,
    this.onTap,
    this.isFavorite = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.all(8),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: DigimonImage(imageUrl: imageUrl, borderRadius: 8),
              ),
            ),
            Expanded(
              child: LargeText(name),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: isFavorite
                  ? Icon(Icons.favorite, color: Colors.red, size: 24)
                  : SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}
