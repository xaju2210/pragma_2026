import 'dart:convert';

import 'package:app_pragma_prueba/features/cats/data/models/model_cat_weight.dart';
import 'package:app_pragma_prueba/features/cats/domain/entities/entity_cat.dart';

class ModelCat extends EntityCat {
  const ModelCat({
    required super.weight,
    required super.id,
    required super.name,
    required super.cfaUrl,
    required super.vetstreetUrl,
    required super.vcahospitalsUrl,
    required super.temperament,
    required super.origin,
    required super.countryCodes,
    required super.countryCode,
    required super.description,
    required super.lifeSpan,
    required super.indoor,
    required super.lap,
    required super.altNames,
    required super.adaptability,
    required super.affectionLevel,
    required super.childFriendly,
    required super.dogFriendly,
    required super.energyLevel,
    required super.grooming,
    required super.healthIssues,
    required super.intelligence,
    required super.sheddingLevel,
    required super.socialNeeds,
    required super.strangerFriendly,
    required super.vocalisation,
    required super.experimental,
    required super.hairless,
    required super.natural,
    required super.rare,
    required super.rex,
    required super.suppressedTail,
    required super.shortLegs,
    required super.wikipediaUrl,
    required super.hypoallergenic,
    required super.referenceImageId,
    super.urlPhoto = '',
  });

  factory ModelCat.fromMap(Map<String, dynamic> json) {
    int parseInt(dynamic value) {
      if (value is int) return value;
      if (value is String) return int.tryParse(value) ?? 0;
      return 0;
    }

    return ModelCat(
      weight: ModelCatWeight.fromMap(
        (json['weight'] as Map<String, dynamic>?) ?? <String, dynamic>{},
      ),
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      cfaUrl: json['cfa_url']?.toString() ?? '',
      vetstreetUrl: json['vetstreet_url']?.toString() ?? '',
      vcahospitalsUrl: json['vcahospitals_url']?.toString() ?? '',
      temperament: json['temperament']?.toString() ?? '',
      origin: json['origin']?.toString() ?? '',
      countryCodes: json['country_codes']?.toString() ?? '',
      countryCode: json['country_code']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      lifeSpan: json['life_span']?.toString() ?? '',
      indoor: parseInt(json['indoor']),
      lap: parseInt(json['lap']),
      altNames: json['alt_names']?.toString() ?? '',
      adaptability: parseInt(json['adaptability']),
      affectionLevel: parseInt(json['affection_level']),
      childFriendly: parseInt(json['child_friendly']),
      dogFriendly: parseInt(json['dog_friendly']),
      energyLevel: parseInt(json['energy_level']),
      grooming: parseInt(json['grooming']),
      healthIssues: parseInt(json['health_issues']),
      intelligence: parseInt(json['intelligence']),
      sheddingLevel: parseInt(json['shedding_level']),
      socialNeeds: parseInt(json['social_needs']),
      strangerFriendly: parseInt(json['stranger_friendly']),
      vocalisation: parseInt(json['vocalisation']),
      experimental: parseInt(json['experimental']),
      hairless: parseInt(json['hairless']),
      natural: parseInt(json['natural']),
      rare: parseInt(json['rare']),
      rex: parseInt(json['rex']),
      suppressedTail: parseInt(json['suppressed_tail']),
      shortLegs: parseInt(json['short_legs']),
      wikipediaUrl: json['wikipedia_url']?.toString() ?? '',
      hypoallergenic: parseInt(json['hypoallergenic']),
      referenceImageId: json['reference_image_id']?.toString() ?? '',
      urlPhoto: json['urlPhoto']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'weight': (weight as ModelCatWeight).toMap(),
      'id': id,
      'name': name,
      'cfa_url': cfaUrl,
      'vetstreet_url': vetstreetUrl,
      'vcahospitals_url': vcahospitalsUrl,
      'temperament': temperament,
      'origin': origin,
      'country_codes': countryCodes,
      'country_code': countryCode,
      'description': description,
      'life_span': lifeSpan,
      'indoor': indoor,
      'lap': lap,
      'alt_names': altNames,
      'adaptability': adaptability,
      'affection_level': affectionLevel,
      'child_friendly': childFriendly,
      'dog_friendly': dogFriendly,
      'energy_level': energyLevel,
      'grooming': grooming,
      'health_issues': healthIssues,
      'intelligence': intelligence,
      'shedding_level': sheddingLevel,
      'social_needs': socialNeeds,
      'stranger_friendly': strangerFriendly,
      'vocalisation': vocalisation,
      'experimental': experimental,
      'hairless': hairless,
      'natural': natural,
      'rare': rare,
      'rex': rex,
      'suppressed_tail': suppressedTail,
      'short_legs': shortLegs,
      'wikipedia_url': wikipediaUrl,
      'hypoallergenic': hypoallergenic,
      'reference_image_id': referenceImageId,
      'urlPhoto': urlPhoto,
    };
  }

  factory ModelCat.fromJson(String source) {
    return ModelCat.fromMap(json.decode(source) as Map<String, dynamic>);
  }

  String toJson() {
    return json.encode(toMap());
  }
}
