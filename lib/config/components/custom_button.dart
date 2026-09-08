import 'package:bloc_architecture/config/components/colors_plate.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final double height;
  final double width;
  final String text;
  final VoidCallback? onPressed;
  const CustomButton({
    super.key,
    this.height = 45,
    this.width = 200,
    required this.text,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: ColorsPlate.blueColor,
        ),
        child: Center(child: Text(text)),
      ),
    );
  }
}
