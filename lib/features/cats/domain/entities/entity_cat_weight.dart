class EntityCatWeight {
  final String imperial;
  final String metric;

  const EntityCatWeight({
    required this.imperial,
    required this.metric,
  });

  EntityCatWeight copyWith({
    String? imperial,
    String? metric,
  }) {
    return EntityCatWeight(
      imperial: imperial ?? this.imperial,
      metric: metric ?? this.metric,
    );
  }
}
