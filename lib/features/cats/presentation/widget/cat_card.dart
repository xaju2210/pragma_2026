import 'package:flutter/material.dart';
import 'package:app_pragma_prueba/features/cats/domain/entities/entity_cat.dart';
import 'package:app_pragma_prueba/shared/theme/app_theme.dart';
import 'package:app_pragma_prueba/shared/widgets/image/custom_image_network.dart';

class CatCard extends StatelessWidget {
  final EntityCat cat;
  final String? imageUrl;
  final int maxIntelligence;
  final VoidCallback onTapDetail;

  const CatCard({
    super.key,
    required this.cat,
    required this.imageUrl,
    required this.maxIntelligence,
    required this.onTapDetail,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 35),
      color: AppTheme.colorWhite,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        cat.name,
                        style: Theme.of(context).textTheme.titleMedium,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    TextButton(
                      onPressed: onTapDetail,
                      child: const Text("Ver más..."),
                    ),
                  ],
                ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: SizedBox(
                    width: constraints.maxWidth - 20,
                    height: constraints.maxWidth - 20,
                    child: CustomImageNetwork(url: imageUrl),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: RichText(
                        text: TextSpan(
                          text: "País de origen :",
                          style: Theme.of(context).textTheme.titleMedium,
                          children: [
                            TextSpan(
                              text: "\n${cat.origin}",
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RichText(
                            text: TextSpan(
                              text: "Inteligencia :",
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                          ),
                          Row(
                            children: List.generate(
                              maxIntelligence,
                              (i) => Icon(
                                i < cat.intelligence
                                    ? Icons.star
                                    : Icons.star_border_outlined,
                                color: i < cat.intelligence
                                    ? Colors.yellow[700]
                                    : Colors.grey,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
              ],
            );
          },
        ),
      ),
    );
  }
}
