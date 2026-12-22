import 'package:flutter/material.dart';
import 'package:flutter_fundmentals2/core/utils/colors_manager.dart';
import 'package:flutter_fundmentals2/core/utils/size_manager.dart';

class CircleAddAndRemoveButton extends StatelessWidget {
  final bool isAdd;
  final VoidCallback onPressed;

  const CircleAddAndRemoveButton({
    super.key,
    required this.onPressed,
    this.isAdd = true,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        shape: const CircleBorder(),
        padding: AppPadding.all12,
        backgroundColor: ColorManager.greyBlue,
      ),
      child: Icon(
        isAdd ? Icons.add : Icons.remove,
        color: Colors.white,
        size: IconSizes.medium,
      ),
    );
  }
}
