import 'package:app_pragma_prueba/features/cats/domain/entities/entity_cat_weight.dart';

class ModelCatWeight extends EntityCatWeight {
  const ModelCatWeight({
    required super.imperial,
    required super.metric,
  });

  factory ModelCatWeight.fromMap(Map<String, dynamic> json) {
    return ModelCatWeight(
      imperial: json['imperial']?.toString() ?? '',
      metric: json['metric']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'imperial': imperial,
      'metric': metric,
    };
  }
}
