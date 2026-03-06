import 'package:flutter/material.dart';

class CatAdaptabilityBar extends StatelessWidget {
  final int level;
  final int maxLevel;

  const CatAdaptabilityBar({
    super.key,
    required this.level,
    this.maxLevel = 5,
  });

  @override
  Widget build(BuildContext context) {
    final Color activeColor = level < 3 ? Colors.yellow[700]! : Colors.green;

    return Row(
      children: List.generate(
        maxLevel,
        (index) {
          final bool isActive = index < level;

          return Expanded(
            child: Container(
              margin: EdgeInsets.only(
                right: index == maxLevel - 1 ? 0 : 10,
              ),
              height: 20,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                border: Border.all(
                  color: isActive ? activeColor : Colors.grey,
                ),
                color: isActive ? activeColor : Colors.white,
              ),
            ),
          );
        },
      ),
    );
  }
}
