import 'package:app_pragma_prueba/features/cats/domain/entities/entity_cat.dart';
import 'package:app_pragma_prueba/features/cats/presentation/widget/cat_adaptability_bar.dart';
import 'package:app_pragma_prueba/features/cats/presentation/widget/cat_info_section.dart';
import 'package:app_pragma_prueba/features/cats/presentation/widget/cat_rating_stars.dart';
import 'package:app_pragma_prueba/shared/widgets/image/custom_image_network.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ScreenDetail extends StatelessWidget {
  final EntityCat objCat;

  const ScreenDetail({
    super.key,
    required this.objCat,
  });

  static const int maxIntelligence = 5;
  static const int maxAdaptability = 5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(objCat.name),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
          child: Column(
            children: [
              Expanded(
                flex: 5,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: SizedBox(
                    width: double.infinity,
                    child: CustomImageNetwork(
                      url: objCat.urlPhoto,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Expanded(
                flex: 6,
                child: ListView(
                  children: [
                    _HeaderInfo(
                      origin: objCat.origin,
                      intelligence: objCat.intelligence,
                      maxIntelligence: maxIntelligence,
                    ),
                    const SizedBox(height: 16),
                    _AdaptabilitySection(
                      level: objCat.adaptability,
                      maxLevel: maxAdaptability,
                    ),
                    const SizedBox(height: 16),
                    CatInfoSection(
                      title: 'Descripción',
                      content: objCat.description,
                    ),
                    const SizedBox(height: 16),
                    CatInfoSection(
                      title: 'Tiempo de vida',
                      content: objCat.lifeSpan,
                    ),
                    const SizedBox(height: 16),
                    _WikipediaSection(
                      url: objCat.wikipediaUrl,
                    ),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeaderInfo extends StatelessWidget {
  final String origin;
  final int intelligence;
  final int maxIntelligence;

  const _HeaderInfo({
    required this.origin,
    required this.intelligence,
    required this.maxIntelligence,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: RichText(
            text: TextSpan(
              text: 'País de origen :',
              style: Theme.of(context).textTheme.titleMedium,
              children: [
                TextSpan(
                  text: '\n$origin',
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
              Text(
                'Inteligencia :',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 4),
              CatRatingStars(
                value: intelligence,
                maxValue: maxIntelligence,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _AdaptabilitySection extends StatelessWidget {
  final int level;
  final int maxLevel;

  const _AdaptabilitySection({
    required this.level,
    required this.maxLevel,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Adaptabilidad: ',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Text(
              '($level/$maxLevel)',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
        const SizedBox(height: 8),
        CatAdaptabilityBar(
          level: level,
          maxLevel: maxLevel,
        ),
      ],
    );
  }
}

class _WikipediaSection extends StatelessWidget {
  final String url;

  const _WikipediaSection({
    required this.url,
  });

  Future<void> _openWikipedia() async {
    final uri = Uri.tryParse(url);
    if (uri == null) return;

    await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (url.trim().isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Más información:',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 5),
        InkWell(
          onTap: _openWikipedia,
          child: Text(
            url,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontStyle: FontStyle.italic,
                  decoration: TextDecoration.underline,
                ),
          ),
        ),
      ],
    );
  }
}
