import 'package:flutter/material.dart';
import 'package:flutter_fundmentals2/core/enums/gender.dart';
import 'package:flutter_fundmentals2/core/utils/style_manager.dart';
import 'package:flutter_fundmentals2/features/home/presentation/sections/gender_section/gender_section.dart';
import 'package:flutter_fundmentals2/features/home/presentation/sections/height_section/height_section.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double height = 150;
  Gender gender = Gender.male;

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
            GenderSection(gender: gender, onChanged: (value) => gender = value),
            const SizedBox(height: 10),
            HeightSection(height: height, onChanged: (value) => height = value),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
