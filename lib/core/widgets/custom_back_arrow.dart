import 'package:flutter/material.dart';

class CustomBackButton extends StatelessWidget {
  final Color color;
  final double size;

  const CustomBackButton({
    super.key,
    this.color = Colors.black,
    this.size = 18,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(
        Icons.arrow_back_ios,
        size: size,
        color: color,
      ),
      onPressed: () {
        Navigator.pop(context);
      },
    );
  }
}