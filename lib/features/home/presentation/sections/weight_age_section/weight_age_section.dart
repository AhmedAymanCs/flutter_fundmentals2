import 'package:flutter/material.dart';
import 'package:flutter_fundmentals2/core/utils/size_manager.dart';
import 'package:flutter_fundmentals2/features/home/presentation/sections/weight_age_section/widgets/weight_age_card.dart';

class WeightAndAgeSection extends StatelessWidget {
  final int weight;
  final int age;
  final ValueChanged<int> onWeightChanged;
  final ValueChanged<int> onAgeChanged;

  const WeightAndAgeSection({
    super.key,
    required this.weight,
    required this.age,
    required this.onWeightChanged,
    required this.onAgeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: WeightAgeCard(
            title: 'Weight',
            value: weight,
            onChanged: onWeightChanged,
          ),
        ),
        Gap.w12,
        Expanded(
          child: WeightAgeCard(
            title: 'Age',
            value: age,
            onChanged: onAgeChanged,
          ),
        ),
      ],
    );
  }
}
