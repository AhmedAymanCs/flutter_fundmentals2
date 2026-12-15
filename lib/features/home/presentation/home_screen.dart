import 'package:flutter/material.dart';
import 'package:flutter_fundmentals2/core/utils/style_manager.dart';
import 'package:flutter_fundmentals2/core/widgets/main_button.dart';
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
        elevation: 5,
        shadowColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            Expanded(
              child: GenderSection(
                gender: controller.gender,
                onChanged: controller.setGender,
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: HeightSection(
                height: controller.height,
                onChanged: controller.setHeight,
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: WeightAndAgeSection(
                weight: controller.weight,
                age: controller.age,
                onWeightChanged: controller.setWeight,
                onAgeChanged: controller.setAge,
              ),
            ),
            MainButton(
              onTap: () => controller.navToResultWithData(context),
              title: 'Calculate',
            ),
          ],
        ),
      ),
    );
  }
}
