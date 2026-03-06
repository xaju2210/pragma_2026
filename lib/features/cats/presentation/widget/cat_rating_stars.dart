import 'package:flutter/material.dart';

class CatRatingStars extends StatelessWidget {
  final int value;
  final int maxValue;

  const CatRatingStars({
    super.key,
    required this.value,
    required this.maxValue,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(
        maxValue,
        (index) => Icon(
          index < value ? Icons.star : Icons.star_border_outlined,
          color: index < value ? Colors.yellow[700] : Colors.grey,
        ),
      ),
    );
  }
}
