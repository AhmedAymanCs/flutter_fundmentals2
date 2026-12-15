import 'package:flutter/material.dart';
import 'package:flutter_fundmentals2/core/utils/style_manager.dart';
import 'package:flutter_fundmentals2/features/home/logic/home_controller.dart';
import 'package:flutter_fundmentals2/features/home/presentation/sections/gender_section/gender_section.dart';
import 'package:flutter_fundmentals2/features/home/presentation/sections/height_section/height_section.dart';
import 'package:flutter_fundmentals2/features/home/presentation/sections/weight_age_section/weight_age_section.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final HomeController controller = HomeController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Bmi', style: TextStyleManager.white30Bold),
        centerTitle: true,
        elevation: 11,
        shadowColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            GenderSection(
              gender: controller.gender,
              onChanged: controller.setGender,
            ),
            const SizedBox(height: 35),
            HeightSection(
              height: controller.height,
              onChanged: controller.setHeight,
            ),
            const SizedBox(height: 35),
            WeightAndAgeSection(
              weight: controller.weight,
              age: controller.age,
              onWeightChanged: controller.setWeight,
              onAgeChanged: controller.setAge,
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                child: const Text('Calculate'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
